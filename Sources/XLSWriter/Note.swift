import Cxlslib

/// A cell note (comment). Non-owning handle.
public struct Note {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    public func setFillColor(red: UInt8, green: UInt8, blue: UInt8) {
        xlsNoteSetFillColor(handle, red, green, blue)
    }
}
