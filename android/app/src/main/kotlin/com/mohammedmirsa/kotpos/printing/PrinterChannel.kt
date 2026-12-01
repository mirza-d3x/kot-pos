package com.mohammedmirsa.kotpos.printing

import android.content.Context
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class PrinterChannel(context: Context, messenger: BinaryMessenger) {
    private val printer = BluetoothPrinter(context)
    private val worker = Executors.newSingleThreadExecutor()
    private val mainThread = Handler(Looper.getMainLooper())
    private val channel = MethodChannel(messenger, "kot_pos/printer")

    init {
        channel.setMethodCallHandler(::handle)
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        worker.execute(printer::close)
        worker.shutdown()
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "listPrinters" -> runInBackground(result) { printer.list().map { it.toMap() } }

            "connectedPrinterId" -> runInBackground(result) { printer.connectedId() }

            "connect" -> runInBackground(result) {
                printer.connect(idOf(call))
                null
            }

            "disconnect" -> runInBackground(result) {
                printer.disconnect()
                null
            }

            "print" -> runInBackground(result) {
                printer.print(idOf(call), requireNotNull(call.argument<ByteArray>("bytes")))
                null
            }

            else -> result.notImplemented()
        }
    }

    private fun idOf(call: MethodCall): String = requireNotNull(call.argument<String>("id"))

    private fun runInBackground(result: MethodChannel.Result, task: () -> Any?) {
        worker.execute {
            val reply = runCatching(task)
            mainThread.post {
                reply.fold(
                    onSuccess = result::success,
                    onFailure = { result.error(codeOf(it), it.message, null) },
                )
            }
        }
    }

    private fun codeOf(error: Throwable): String = when (error) {
        is PrinterException -> error.code
        is SecurityException -> PrinterException.PERMISSION_DENIED
        else -> PrinterException.IO_ERROR
    }
}
