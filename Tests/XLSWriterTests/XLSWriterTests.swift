import Testing
import Foundation
import XLSWriter

@Test func createSimpleWorkbook() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Test")

    ws.label(row: 0, column: 0, text: "Hello")
    ws.number(row: 1, column: 0, value: 42.0)
    ws.integer(row: 2, column: 0, value: -7)
    ws.boolean(row: 3, column: 0, value: true)
    ws.blank(row: 4, column: 0)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_simple.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))

    let attrs = try FileManager.default.attributesOfItem(atPath: tmpPath)
    let size = attrs[.size] as! UInt64
    #expect(size > 0)
}

@Test func multipleSheets() throws {
    let wb = Workbook()

    let ws1 = wb.addSheet(name: "Sheet1")
    ws1.label(row: 0, column: 0, text: "First")

    let ws2 = wb.addSheet(name: "Sheet2")
    ws2.label(row: 0, column: 0, text: "Second")
    ws2.makeActive()

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_multi.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func fontAndFormatting() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Formatted")

    let font = wb.addFont(name: "Arial")
    font.setHeight(240) // 12pt (height is in 1/20th of a point)
    font.setBoldStyle(.bold)
    font.setColor(.red)
    font.setItalic(true)

    let xf = wb.addExtendedFormat(font: font)
    xf.setHorizontalAlignment(.center)
    xf.setFillForegroundColor(.lightYellow)
    xf.setFillStyle(.solid)
    xf.setBorderStyle(.bottom, style: .thin)

    let cell = ws.label(row: 0, column: 0, text: "Styled", format: xf)
    #expect(cell.row == 0)
    #expect(cell.column == 0)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_format.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func cellLayout() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Layout")

    ws.label(row: 0, column: 0, text: "Wide column")
    ws.setColumnWidth(0, width: 8000)
    ws.setRowHeight(0, height: 400)

    ws.label(row: 0, column: 0, text: "Merged")
    ws.merge(firstRow: 0, firstColumn: 0, lastRow: 0, lastColumn: 2)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_layout.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func workbookProperties() throws {
    let wb = Workbook()
    wb.setProperty(.author, value: "Test Author")
    wb.setProperty(.title, value: "Test Title")
    wb.setWindowSize(width: 800, height: 600)

    let ws = wb.addSheet(name: "Props")
    ws.label(row: 0, column: 0, text: "Check properties in Excel")

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_props.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func findCell() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Find")

    ws.label(row: 5, column: 3, text: "Target")

    let found = ws.findCell(row: 5, column: 3)
    #expect(found != nil)
    #expect(found?.row == 5)
    #expect(found?.column == 3)

    let notFound = ws.findCell(row: 99, column: 99)
    #expect(notFound == nil)
}

@Test func inlineCellFormatting() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Inline")

    let cell = ws.label(row: 0, column: 0, text: "Bold Italic")
    cell.setFontBold(.bold)
    cell.setFontItalic(true)
    cell.setFontColor(.blue)
    cell.setFillForegroundColor(.lightGreen)
    cell.setFillStyle(.solid)
    cell.setWrap(true)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_inline.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func hyperlink() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Links")

    let cell = ws.label(row: 0, column: 0, text: "Visit Example")
    ws.setHyperLink(cell: cell, url: "http://example.com")

    let cell2 = ws.label(row: 1, column: 0, text: "With Mark")
    ws.setHyperLink(cell: cell2, url: "http://example.com", mark: "section1")

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_links.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func customNumberFormat() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Custom")

    let fmt = wb.addFormat(formatString: "#,##0.00")
    let xf = wb.addExtendedFormat()
    xf.setFormat(fmt)

    ws.number(row: 0, column: 0, value: 1234567.89, format: xf)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_custom_fmt.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func formulaCell() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Formulas")

    ws.number(row: 0, column: 0, value: 10.0)
    ws.number(row: 1, column: 0, value: 20.0)
    ws.number(row: 2, column: 0, value: 30.0)

    // SUM(A1:A3)
    let formula = ws.createFormula()
    let a1 = ws.findCell(row: 0, column: 0)!
    let a3 = ws.findCell(row: 2, column: 0)!
    formula.pushCellAreaReference(upperLeft: a1, lowerRight: a3, mode: .relativeA1)
    formula.pushFunction(.sum, argCount: 1)
    let result = ws.formulaCell(row: 3, column: 0, formula: formula)
    #expect(result.row == 3)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_formula.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func noteCreation() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Notes")

    ws.label(row: 0, column: 0, text: "Has note")
    let note = ws.note(row: 0, column: 0, author: "Tester", remark: "This is a comment")
    note.setFillColor(red: 255, green: 255, blue: 200)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_notes.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func rangeGroup() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Range")

    for r: UInt32 in 0..<5 {
        ws.label(row: r, column: 0, text: "Row \(r)")
    }

    let range = ws.rangeGroup(row1: 0, column1: 0, row2: 4, column2: 0)
    range.setCellColor(.lightBlue)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_range.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func extendedFormatGetters() {
    let wb = Workbook()
    let xf = wb.addExtendedFormat()

    xf.setHorizontalAlignment(.center)
    xf.setVerticalAlignment(.bottom)
    xf.setFillStyle(.solid)
    xf.setLocked(true)
    xf.setHidden(false)
    xf.setWrap(true)

    #expect(xf.isLocked == true)
    #expect(xf.isHidden == false)
    #expect(xf.isWrap == true)
}

@Test func fontGetters() {
    let wb = Workbook()
    let font = wb.addFont(name: "Helvetica")

    font.setHeight(200)
    font.setBoldStyle(.bold)
    font.setColor(.red)

    #expect(font.height == 200)
}

@Test func cellAdditionalMethods() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Extra")

    let cell = ws.label(row: 0, column: 0, text: "Test")
    cell.setFontOutline(true)
    cell.setFontShadow(true)
    cell.setBorderColor(.top, colorIndex: 10)

    _ = cell.xfIndex

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_extra.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func errorCell() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Errors")

    ws.error(row: 0, column: 0, code: .divisionByZero)
    ws.error(row: 1, column: 0, code: .notAvailable)

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_errors.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}

@Test func dataValidation() throws {
    let wb = Workbook()
    let ws = wb.addSheet(name: "Validation")

    let cell = ws.number(row: 0, column: 0, value: 50.0)

    let cond1 = ws.createFormula()
    cond1.pushInteger(1)
    let cond2 = ws.createFormula()
    cond2.pushInteger(100)

    let options: ValidationOptions = [.typeInteger, .opBetween, .showPromptIfSelected]

    ws.validateCell(
        cell,
        options: options,
        condition1: cond1,
        condition2: cond2,
        promptTitle: "Enter a number",
        promptText: "Value must be between 1 and 100"
    )

    let tmpPath = NSTemporaryDirectory() + "xlswriter_test_validation.xls"
    defer { try? FileManager.default.removeItem(atPath: tmpPath) }

    try wb.dump(to: tmpPath)
    #expect(FileManager.default.fileExists(atPath: tmpPath))
}
