import Cxlslib

/// An extended format (xf_t) controlling cell appearance. Non-owning handle.
public struct ExtendedFormat {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    // MARK: - Font

    public func setFont(_ font: Font) {
        xlsXformatSetFont(handle, font.handle)
    }

    public func getFont() -> Font {
        Font(xlsXformatGetFont(handle))
    }

    public var fontIndex: UInt16 { xlsXformatGetFontIndex(handle) }

    // MARK: - Number format

    public func setFormat(_ format: NumberFormat) {
        xlsXformatSetFormat(handle, format.cValue)
    }

    public func setFormat(_ format: Format) {
        xlsXformatSetFormatP(handle, format.handle)
    }

    public var formatIndex: UInt16 { xlsXformatGetFormatIndex(handle) }

    public var format: NumberFormat? { NumberFormat(cValue: xlsXformatGetFormat(handle)) }

    // MARK: - Alignment

    public func setHorizontalAlignment(_ alignment: HorizontalAlignment) {
        xlsXformatSetHAlign(handle, alignment.cValue)
    }

    public var horizontalAlignment: UInt8 { xlsXformatGetHAlign(handle) }

    public func setVerticalAlignment(_ alignment: VerticalAlignment) {
        xlsXformatSetVAlign(handle, alignment.cValue)
    }

    public var verticalAlignment: UInt8 { xlsXformatGetVAlign(handle) }

    public func setIndent(_ indent: IndentOption) {
        xlsXformatSetIndent(handle, indent.cValue)
    }

    public var indent: UInt8 { xlsXformatGetIndent(handle) }

    public func setTextOrientation(_ orientation: TextOrientation) {
        xlsXformatSetTxtOrientation(handle, orientation.cValue)
    }

    public var textOrientation: UInt8 { xlsXformatGetTxtOrientation(handle) }

    // MARK: - Fill

    public func setFillForegroundColor(_ color: Color) {
        xlsXformatSetFillFGColor(handle, color.cValue)
    }

    /// Set fill foreground color using a raw BIFF8 palette index (0x08-0x3F).
    public func setFillForegroundColorIndex(_ index: UInt8) {
        xlsXformatSetFillFGColorIdx(handle, index)
    }

    public var fillForegroundColorIndex: UInt16 { xlsXformatGetFillFGColorIdx(handle) }

    public func setFillBackgroundColor(_ color: Color) {
        xlsXformatSetFillBGColor(handle, color.cValue)
    }

    public var fillBackgroundColorIndex: UInt16 { xlsXformatGetFillBGColorIdx(handle) }

    public func setFillStyle(_ fill: FillStyle) {
        xlsXformatSetFillStyle(handle, fill.cValue)
    }

    public var fillStyle: UInt8 { xlsXformatGetFillStyle(handle) }

    // MARK: - Border

    public func setBorderStyle(_ side: BorderSide, style: BorderStyle) {
        xlsXformatSetBorderStyle(handle, side.cValue, style.cValue)
    }

    public func getBorderStyle(_ side: BorderSide) -> UInt8 {
        xlsXformatGetBorderStyle(handle, side.cValue)
    }

    public func setBorderColor(_ side: BorderSide, color: Color) {
        xlsXformatSetBorderColor(handle, side.cValue, color.cValue)
    }

    public func setBorderColor(_ side: BorderSide, colorIndex: UInt8) {
        xlsXformatSetBorderColorIdx(handle, side.cValue, colorIndex)
    }

    public func getBorderColorIndex(_ side: BorderSide) -> UInt16 {
        xlsXformatGetBorderColorIdx(handle, side.cValue)
    }

    // MARK: - Protection

    public func setLocked(_ locked: Bool) {
        xlsXformatSetLocked(handle, locked)
    }

    public var isLocked: Bool { xlsXformatIsLocked(handle) }

    public func setHidden(_ hidden: Bool) {
        xlsXformatSetHidden(handle, hidden)
    }

    public var isHidden: Bool { xlsXformatIsHidden(handle) }

    public func setWrap(_ wrap: Bool) {
        xlsXformatSetWrap(handle, wrap)
    }

    public var isWrap: Bool { xlsXformatIsWrap(handle) }

    // MARK: - Cell mode

    public func setCellMode(_ cellMode: Bool) {
        xlsXformatSetCellMode(handle, cellMode)
    }

    public var isCell: Bool { xlsXformatIsCell(handle) }
}

/// A custom number format string. Non-owning handle.
public struct Format {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }
}
