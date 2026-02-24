import Cxlslib

/// A cell within a worksheet. Non-owning handle.
public struct Cell {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    public var row: UInt32 { xlsCellGetRow(handle) }
    public var column: UInt32 { xlsCellGetCol(handle) }

    // MARK: - Format

    public func setFont(_ font: Font) {
        xlsCellFont(handle, font.handle)
    }

    public func setFormat(_ format: NumberFormat) {
        xlsCellFormat(handle, format.cValue)
    }

    public func setFormat(_ format: Format) {
        xlsCellFormatP(handle, format.handle)
    }

    public func setExtendedFormat(_ xf: ExtendedFormat) {
        xlsCellSetXF(handle, xf.handle)
    }

    // MARK: - Alignment

    public func setHorizontalAlignment(_ alignment: HorizontalAlignment) {
        xlsCellHalign(handle, alignment.cValue)
    }

    public func setVerticalAlignment(_ alignment: VerticalAlignment) {
        xlsCellValign(handle, alignment.cValue)
    }

    public func setIndent(_ indent: IndentOption) {
        xlsCellIndent(handle, indent.cValue)
    }

    public func setOrientation(_ orientation: TextOrientation) {
        xlsCellOrientation(handle, orientation.cValue)
    }

    public func setWrap(_ wrap: Bool) {
        xlsCellWrap(handle, wrap)
    }

    // MARK: - Fill

    public func setFillForegroundColor(_ color: Color) {
        xlsCellFillfgcolor(handle, color.cValue)
    }

    public func setFillBackgroundColor(_ color: Color) {
        xlsCellFillbgcolor(handle, color.cValue)
    }

    public func setFillStyle(_ fill: FillStyle) {
        xlsCellFillstyle(handle, fill.cValue)
    }

    // MARK: - Border

    public func setBorderStyle(_ side: BorderSide, style: BorderStyle) {
        xlsCellBorderstyle(handle, side.cValue, style.cValue)
    }

    public func setBorderColor(_ side: BorderSide, color: Color) {
        xlsCellBordercolor(handle, side.cValue, color.cValue)
    }

    // MARK: - Protection

    public func setLocked(_ locked: Bool) {
        xlsCellLocked(handle, locked)
    }

    public func setHidden(_ hidden: Bool) {
        xlsCellHidden(handle, hidden)
    }

    // MARK: - Inline font overrides

    public func setFontName(_ name: String) {
        name.withCString { xlsCellFontname(handle, $0) }
    }

    public func setFontHeight(_ height: UInt16) {
        xlsCellFontheight(handle, height)
    }

    public func setFontBold(_ boldness: Boldness) {
        xlsCellFontbold(handle, boldness.cValue)
    }

    public func setFontUnderline(_ underline: UnderlineStyle) {
        xlsCellFontunderline(handle, underline.cValue)
    }

    public func setFontScript(_ script: ScriptStyle) {
        xlsCellFontscript(handle, script.cValue)
    }

    public func setFontColor(_ color: Color) {
        xlsCellFontcolor(handle, color.cValue)
    }

    public func setFontItalic(_ italic: Bool) {
        xlsCellFontitalic(handle, italic)
    }

    public func setFontStrikeout(_ strikeout: Bool) {
        xlsCellFontstrikeout(handle, strikeout)
    }

    public func setFontOutline(_ outline: Bool) {
        xlsCellFontoutline(handle, outline)
    }

    public func setFontShadow(_ shadow: Bool) {
        xlsCellFontshadow(handle, shadow)
    }

    // MARK: - Border (by color index)

    public func setBorderColor(_ side: BorderSide, colorIndex: UInt8) {
        xlsCellBordercolorIdx(handle, side.cValue, colorIndex)
    }

    // MARK: - XF index

    public var xfIndex: UInt16 { xlsCellGetXFIndex(handle) }
}
