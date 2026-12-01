package com.mohammedmirsa.kotpos.printing

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothClass
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.os.Build
import java.io.IOException
import java.util.UUID

@SuppressLint("MissingPermission")
class BluetoothPrinter(private val context: Context) {
    private class Link(val id: String, val socket: BluetoothSocket)

    @Volatile
    private var link: Link? = null

    private val linkLostReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (deviceOf(intent)?.address == link?.id) disconnect()
        }
    }

    init {
        listenForLostLinks()
    }

    fun list(): List<PrinterInfo> {
        val adapter = adapter()
        if (!hasPermission() || adapter == null || !adapter.isEnabled) return emptyList()
        return adapter.bondedDevices.map {
            PrinterInfo(it.address, it.name ?: it.address, kindOf(it))
        }
    }

    fun connectedId(): String? = link?.id

    fun connect(id: String) {
        disconnect()
        link = Link(id, openSocket(pairedDevice(id)))
    }

    fun disconnect() {
        val current = link
        link = null
        runCatching { current?.socket?.close() }
    }

    fun print(id: String, bytes: ByteArray) {
        if (link?.id != id) connect(id)
        try {
            write(bytes)
        } catch (error: IOException) {
            connect(id)
            write(bytes)
        }
    }

    fun close() {
        context.unregisterReceiver(linkLostReceiver)
        disconnect()
    }

    private fun write(bytes: ByteArray) {
        val socket = link?.socket ?: throw IOException("Printer link closed")
        socket.outputStream.write(bytes)
        socket.outputStream.flush()
    }

    private fun pairedDevice(id: String): BluetoothDevice {
        if (!hasPermission()) throw PrinterException(PrinterException.PERMISSION_DENIED)
        val adapter = adapter()?.takeIf { it.isEnabled }
            ?: throw PrinterException(PrinterException.BLUETOOTH_OFF)
        return adapter.bondedDevices.firstOrNull { it.address == id }
            ?: throw PrinterException(PrinterException.PRINTER_NOT_FOUND)
    }

    private fun openSocket(device: BluetoothDevice): BluetoothSocket =
        runCatching {
            open(device.createRfcommSocketToServiceRecord(SERIAL_PORT_PROFILE))
        }.getOrElse {
            open(device.createInsecureRfcommSocketToServiceRecord(SERIAL_PORT_PROFILE))
        }

    private fun open(socket: BluetoothSocket): BluetoothSocket =
        try {
            socket.also { it.connect() }
        } catch (error: IOException) {
            socket.close()
            throw error
        }

    @SuppressLint("UnspecifiedRegisterReceiverFlag")
    private fun listenForLostLinks() {
        val filter = IntentFilter(BluetoothDevice.ACTION_ACL_DISCONNECTED)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            context.registerReceiver(linkLostReceiver, filter, Context.RECEIVER_EXPORTED)
        } else {
            context.registerReceiver(linkLostReceiver, filter)
        }
    }

    @Suppress("DEPRECATION")
    private fun deviceOf(intent: Intent): BluetoothDevice? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE, BluetoothDevice::class.java)
        } else {
            intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE)
        }

    private fun kindOf(device: BluetoothDevice): PrinterKind {
        val deviceClass = device.bluetoothClass ?: return PrinterKind.UNIDENTIFIED
        return when (deviceClass.majorDeviceClass) {
            BluetoothClass.Device.Major.IMAGING ->
                if (deviceClass.deviceClass and IMAGING_PRINTER_BIT != 0) {
                    PrinterKind.PRINTER
                } else {
                    PrinterKind.UNIDENTIFIED
                }

            BluetoothClass.Device.Major.MISC,
            BluetoothClass.Device.Major.UNCATEGORIZED,
            -> PrinterKind.UNIDENTIFIED

            else -> PrinterKind.OTHER
        }
    }

    private fun adapter(): BluetoothAdapter? =
        context.getSystemService(BluetoothManager::class.java)?.adapter

    private fun hasPermission(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            context.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) ==
            PackageManager.PERMISSION_GRANTED

    private companion object {
        const val IMAGING_PRINTER_BIT = 0x80
        val SERIAL_PORT_PROFILE: UUID = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
    }
}
