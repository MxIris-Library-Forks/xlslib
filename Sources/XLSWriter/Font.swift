import Cxlslib

/// A font definition within a workbook. Non-owning handle.
public struct Font {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    public func setName(_ name: String) {
        name.withCString { xlsFontSetName(handle, $0) }
    }

    public func getName(buffer: UnsafeMutablePointer<CChar>, size: Int) -> String? {
        guard let ptr = xlsFontGetName(handle, buffer, size) else { return nil }
        return String(cString: ptr)
    }

    public func setHeight(_ height: UInt16) {
        xlsFontSetHeight(handle, height)
    }

    public var height: UInt16 { xlsFontGetHeight(handle) }

    public func setBoldStyle(_ boldness: Boldness) {
        xlsFontSetBoldStyle(handle, boldness.cValue)
    }

    public var boldStyle: UInt16 { xlsFontGetBoldStyle(handle) }

    public func setUnderlineStyle(_ style: UnderlineStyle) {
        xlsFontSetUnderlineStyle(handle, style.cValue)
    }

    public var underlineStyle: UInt8 { xlsFontGetUnderlineStyle(handle) }

    public func setScriptStyle(_ style: ScriptStyle) {
        xlsFontSetScriptStyle(handle, style.cValue)
    }

    public var scriptStyle: UInt16 { xlsFontGetScriptStyle(handle) }

    public func setColor(_ color: Color) {
        xlsFontSetColor(handle, color.cValue)
    }

    /// Set font color using a raw BIFF8 palette index (0x08-0x3F).
    public func setColorIndex(_ index: UInt8) {
        xlsFontSetColorIdx(handle, index)
    }

    public var colorIndex: UInt16 { xlsFontGetColorIdx(handle) }

    public func setItalic(_ italic: Bool) {
        xlsFontSetItalic(handle, italic)
    }

    public func setStrikeout(_ strikeout: Bool) {
        xlsFontSetStrikeout(handle, strikeout)
    }

    public var attributes: UInt16 { xlsFontGetAttributes(handle) }

    public func setOutline(_ outline: Bool) {
        xlsFontSetOutline(handle, outline)
    }

    public func setShadow(_ shadow: Bool) {
        xlsFontSetShadow(handle, shadow)
    }
}
