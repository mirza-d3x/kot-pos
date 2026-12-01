package com.mohammedmirsa.kotpos

import com.mohammedmirsa.kotpos.printing.PrinterChannel
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var printerChannel: PrinterChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        printerChannel =
            PrinterChannel(applicationContext, flutterEngine.dartExecutor.binaryMessenger)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        printerChannel?.dispose()
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
