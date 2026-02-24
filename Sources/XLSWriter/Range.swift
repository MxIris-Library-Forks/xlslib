import Cxlslib

/// A cell range group. Non-owning handle.
public struct CellRange {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    public func setCellColor(_ color: Color) {
        xlsRangeCellcolor(handle, color.cValue)
    }
}
