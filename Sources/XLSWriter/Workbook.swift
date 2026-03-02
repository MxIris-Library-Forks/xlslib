import Cxlslib

/// Error thrown when writing a workbook to disk fails.
public enum XLSError: Error {
    case writeFailed
}

/// A writable Excel 97-2003 (.xls) workbook.
///
/// Workbook owns the underlying C handle and frees it on deinit.
/// Create sheets, fonts, and formats through this type, then call ``dump(to:)`` to write the file.
public struct Workbook: ~Copyable {
    let handle: OpaquePointer

    public init() {
        handle = xlsNewWorkbook()
    }

    // MARK: - Sheets

    @discardableResult
    public func addSheet(name: String) -> Sheet {
        let ws = name.withCString { xlsWorkbookSheet(handle, $0) }
        return Sheet(ws!)
    }

    public func sheet(at index: UInt16) -> Sheet? {
        guard let ws = xlsWorkbookGetSheet(handle, index) else { return nil }
        return Sheet(ws)
    }

    // MARK: - Fonts & Formats

    public func addFont(name: String) -> Font {
        let f = name.withCString { xlsWorkbookFont(handle, $0) }
        return Font(f!)
    }

    public func addFormat(formatString: String) -> Format {
        let f = formatString.withCString { xlsWorkbookFormat(handle, $0) }
        return Format(f!)
    }

    public func addExtendedFormat() -> ExtendedFormat {
        ExtendedFormat(xlsWorkbookxFormat(handle))
    }

    public func addExtendedFormat(font: Font) -> ExtendedFormat {
        ExtendedFormat(xlsWorkbookxFormatFont(handle, font.handle))
    }

    // MARK: - Properties

    public func setProperty(_ property: WorkbookProperty, value: String) {
        value.withCString { _ = xlsWorkbookProperty(handle, property.cValue, $0) }
    }

    public func setWindowPosition(horizontal: UInt16, vertical: UInt16) {
        xlsWorkBookWindPosition(handle, horizontal, vertical)
    }

    public func setWindowSize(width: UInt16, height: UInt16) {
        xlsWorkBookWindSize(handle, width, height)
    }

    public func setFirstTab(_ index: UInt16) {
        xlsWorkBookFirstTab(handle, index)
    }

    public func setTabBarWidth(_ width: UInt16) {
        xlsWorkBookTabBarWidth(handle, width)
    }

    // MARK: - Palette

    /// Customize a palette color entry with an exact RGB value.
    /// - Parameters:
    ///   - r: Red component (0-255)
    ///   - g: Green component (0-255)
    ///   - b: Blue component (0-255)
    ///   - index: Palette index (8-63). The BIFF8 palette has 56 user-customizable slots.
    /// - Returns: `true` if the color was set successfully.
    @discardableResult
    public func setColor(r: UInt8, g: UInt8, b: UInt8, at index: UInt8) -> Bool {
        xlsWorkbookSetColor(handle, r, g, b, index)
    }

    // MARK: - Output

    public func dump(to path: String) throws {
        let result = path.withCString { xlsWorkbookDump(handle, $0) }
        if result != 0 {
            throw XLSError.writeFailed
        }
    }

    deinit {
        xlsDeleteWorkbook(handle)
    }
}
