package com.mohammedmirsa.kotpos.printing

enum class PrinterKind(val value: String) {
    PRINTER("printer"),
    UNIDENTIFIED("unidentified"),
    OTHER("other"),
}

data class PrinterInfo(val id: String, val name: String, val kind: PrinterKind) {
    fun toMap() = mapOf("id" to id, "name" to name, "kind" to kind.value)
}

class PrinterException(val code: String) : Exception(code) {
    companion object {
        const val PERMISSION_DENIED = "permission_denied"
        const val BLUETOOTH_OFF = "bluetooth_off"
        const val PRINTER_NOT_FOUND = "printer_not_found"
        const val IO_ERROR = "io_error"
    }
}
