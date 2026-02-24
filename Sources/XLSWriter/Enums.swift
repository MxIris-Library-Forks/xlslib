import Cxlslib

// MARK: - WorkbookProperty

/// Workbook metadata properties.
public enum WorkbookProperty: UInt32, Sendable {
    case author = 1
    case category = 2
    case comments = 3
    case company = 4
    case creatingApplication = 5
    case keywords = 6
    case manager = 7
    case revision = 8
    case subject = 9
    case title = 10
}

extension WorkbookProperty {
    var cValue: property_t { property_t(rawValue: rawValue) }
}

// MARK: - NumberFormat

/// Predefined number format styles.
public enum NumberFormat: UInt32, Sendable {
    case general = 0
    case number1 = 1
    case number2 = 2
    case number3 = 3
    case number4 = 4
    case currency1 = 5
    case currency2 = 6
    case currency3 = 7
    case currency4 = 8
    case percent1 = 9
    case percent2 = 10
    case scientific1 = 11
    case fraction1 = 12
    case fraction2 = 13
    case date1 = 14
    case date2 = 15
    case date3 = 16
    case date4 = 17
    case time1 = 18
    case time2 = 19
    case time3 = 20
    case time4 = 21
    case dateTime = 22
    case accounting1 = 23
    case accounting2 = 24
    case accounting3 = 25
    case accounting4 = 26
    case currency5 = 27
    case currency6 = 28
    case currency7 = 29
    case currency8 = 30
    case time5 = 31
    case time6 = 32
    case time7 = 33
    case scientific2 = 34
    case text = 35
}

extension NumberFormat {
    var cValue: format_number_t { format_number_t(rawValue: rawValue) }
    init?(cValue: format_number_t) { self.init(rawValue: cValue.rawValue) }
}

// MARK: - HorizontalAlignment

/// Horizontal alignment options for cell content.
public enum HorizontalAlignment: UInt32, Sendable {
    case general = 0
    case left = 1
    case center = 2
    case right = 3
    case fill = 4
    case justify = 5
    case centerAcross = 6
}

extension HorizontalAlignment {
    var cValue: halign_option_t { halign_option_t(rawValue: rawValue) }
}

// MARK: - VerticalAlignment

/// Vertical alignment options for cell content.
public enum VerticalAlignment: UInt32, Sendable {
    case top = 0
    case center = 1
    case bottom = 2
    case justify = 3
}

extension VerticalAlignment {
    var cValue: valign_option_t { valign_option_t(rawValue: rawValue) }
}

// MARK: - IndentOption

/// Text indent level and direction options.
public enum IndentOption: UInt32, Sendable {
    case level0 = 0
    case level1 = 1
    case level2 = 2
    case level3 = 3
    case level4 = 4
    case level5 = 5
    case level6 = 6
    case level7 = 7
    case level8 = 8
    case level9 = 9
    case level10 = 10
    case level11 = 11
    case level12 = 12
    case level13 = 13
    case level14 = 14
    case level15 = 15
    case shrinkToFit = 16
    case leftToRight = 17
    case rightToLeft = 18
}

extension IndentOption {
    var cValue: indent_option_t { indent_option_t(rawValue: rawValue) }
}

// MARK: - TextOrientation

/// Text orientation/rotation options.
public enum TextOrientation: UInt32, Sendable {
    case none = 0
    case topToBottom = 1
    case counterClockwise90 = 2
    case clockwise90 = 3
}

extension TextOrientation {
    var cValue: txtori_option_t { txtori_option_t(rawValue: rawValue) }
}

// MARK: - Color

/// Named color palette for cell formatting.
public enum Color: UInt32, Sendable {
    case black = 0
    case darkRed = 1
    case red = 2
    case pink = 3
    case rose = 4
    case brown = 5
    case orange = 6
    case lightOrange = 7
    case gold = 8
    case tan = 9
    case oliveGreen = 10
    case darkYellow = 11
    case lime = 12
    case yellow = 13
    case lightYellow = 14
    case darkGreen = 15
    case green = 16
    case combined08 = 17
    case brightGreen = 18
    case lightGreen = 19
    case darkTeal = 20
    case teal = 21
    case aqua = 22
    case turquoise = 23
    case lightTurquoise = 24
    case darkBlue = 25
    case blue = 26
    case lightBlue = 27
    case skyBlue = 28
    case paleBlue = 29
    case indigo = 30
    case blueGray = 31
    case violet = 32
    case plum = 33
    case lavender = 34
    case gray80 = 35
    case gray50 = 36
    case gray40 = 37
    case gray25 = 38
    case white = 39
    case systemWindowForeground = 40
    case systemWindowBackground = 41
}

extension Color {
    var cValue: color_name_t { color_name_t(rawValue: rawValue) }
}

// MARK: - FillStyle

/// Cell fill pattern styles.
public enum FillStyle: UInt32, Sendable {
    case none = 0
    case solid = 1
    case pattern75 = 2
    case pattern50 = 3
    case pattern25 = 4
    case pattern12 = 5
    case pattern06 = 6
    case horizontalLines = 7
    case verticalLines = 8
    case diagonal = 9
    case inverseDiagonal = 10
    case interDiagonal = 11
    case diagonalThickInter = 12
    case horizontalLinesThin = 13
    case verticalLinesThin = 14
    case diagonalThin = 15
    case inverseDiagonalThin = 16
    case horizontalInterThin = 17
    case horizontalInterThick = 18
}

extension FillStyle {
    var cValue: fill_option_t { fill_option_t(rawValue: rawValue) }
}

// MARK: - BorderStyle

/// Border line styles.
public enum BorderStyle: UInt32, Sendable {
    case none = 0
    case thin = 1
    case medium = 2
    case dashed = 3
    case dotted = 4
    case thick = 5
    case double = 6
    case hair = 7
}

extension BorderStyle {
    var cValue: border_style_t { border_style_t(rawValue: rawValue) }
}

// MARK: - BorderSide

/// Which side of a cell to apply a border to.
public enum BorderSide: UInt32, Sendable {
    case bottom = 0
    case top = 1
    case left = 2
    case right = 3
}

extension BorderSide {
    var cValue: border_side_t { border_side_t(rawValue: rawValue) }
}

// MARK: - Boldness

/// Font weight options.
public enum Boldness: UInt32, Sendable {
    case bold = 0
    case half = 1
    case normal = 2
    case double = 3
}

extension Boldness {
    var cValue: boldness_option_t { boldness_option_t(rawValue: rawValue) }
}

// MARK: - UnderlineStyle

/// Font underline styles.
public enum UnderlineStyle: UInt32, Sendable {
    case none = 0
    case single = 1
    case double = 2
    case singleAccounting = 3
    case doubleAccounting = 4
}

extension UnderlineStyle {
    var cValue: underline_option_t { underline_option_t(rawValue: rawValue) }
}

// MARK: - ScriptStyle

/// Font superscript/subscript styles.
public enum ScriptStyle: UInt32, Sendable {
    case none = 0
    case superscript = 1
    case `subscript` = 2
}

extension ScriptStyle {
    var cValue: script_option_t { script_option_t(rawValue: rawValue) }
}

// MARK: - CellError

/// Excel error code values.
public enum CellError: UInt32, Sendable {
    case null = 0x00
    case divisionByZero = 0x07
    case value = 0x0F
    case reference = 0x17
    case name = 0x1D
    case number = 0x24
    case notAvailable = 0x2A
}

extension CellError {
    var cValue: errcode_t { errcode_t(rawValue: rawValue) }
}

// MARK: - CellAddressMode

/// Cell reference addressing mode for formulas.
public enum CellAddressMode: UInt32, Sendable {
    case relativeA1 = 0xC000
    case absoluteColumnRelativeRow = 0x8000
    case relativeColumnAbsoluteRow = 0x4000
    case absolute = 0
}

extension CellAddressMode {
    var cValue: cell_addr_mode_t { cell_addr_mode_t(rawValue: rawValue) }
}

// MARK: - CellOperationClass

/// Formula token operation class.
public enum CellOperationClass: UInt32, Sendable {
    case `default` = 0
    case reference = 0x20
    case value = 0x40
    case array = 0x60
}

extension CellOperationClass {
    var cValue: cell_op_class_t { cell_op_class_t(rawValue: rawValue) }
}
