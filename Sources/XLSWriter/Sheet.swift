import Cxlslib

/// A worksheet within a workbook.
///
/// Sheet does not own its memory — the parent ``Workbook`` manages its lifetime.
/// Ensure the workbook outlives any sheets obtained from it.
public struct Sheet: ~Copyable {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    // MARK: - Cell creation

    @discardableResult
    public func label(
        row: UInt32, column: UInt32,
        text: String,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = text.withCString {
            xlsWorksheetLabel(handle, row, column, $0, format?.handle)
        }
        return Cell(c!)
    }

    @discardableResult
    public func number(
        row: UInt32, column: UInt32,
        value: Double,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetNumberDbl(handle, row, column, value, format?.handle)
        return Cell(c!)
    }

    @discardableResult
    public func integer(
        row: UInt32, column: UInt32,
        value: Int32,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetNumberInt(handle, row, column, value, format?.handle)
        return Cell(c!)
    }

    @discardableResult
    public func boolean(
        row: UInt32, column: UInt32,
        value: Bool,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetBoolean(handle, row, column, value ? 1 : 0, format?.handle)
        return Cell(c!)
    }

    @discardableResult
    public func blank(
        row: UInt32, column: UInt32,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetBlank(handle, row, column, format?.handle)
        return Cell(c!)
    }

    @discardableResult
    public func error(
        row: UInt32, column: UInt32,
        code: CellError,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetError(handle, row, column, code.cValue, format?.handle)
        return Cell(c!)
    }

    // MARK: - Layout

    public func merge(
        firstRow: UInt32, firstColumn: UInt32,
        lastRow: UInt32, lastColumn: UInt32
    ) {
        xlsWorksheetMerge(handle, firstRow, firstColumn, lastRow, lastColumn)
    }

    public func setColumnWidth(
        _ column: UInt32,
        width: UInt16,
        format: ExtendedFormat? = nil
    ) {
        xlsWorksheetColwidth(handle, column, width, format?.handle)
    }

    public func setRowHeight(
        _ row: UInt32,
        height: UInt16,
        format: ExtendedFormat? = nil
    ) {
        xlsWorksheetRowheight(handle, row, height, format?.handle)
    }

    public func splitWindow(atRow row: UInt16, column: UInt16) {
        xlsWorksheetSplitWindow(handle, row, column)
    }

    public func makeActive() {
        xlsWorksheetMakeActive(handle)
    }

    // MARK: - Lookup

    public func findCell(row: UInt32, column: UInt32) -> Cell? {
        guard let c = xlsWorksheetFindCell(handle, row, column) else { return nil }
        return Cell(c)
    }

    // MARK: - Notes

    @discardableResult
    public func note(
        row: UInt32, column: UInt32,
        author: String,
        remark: String,
        format: ExtendedFormat? = nil
    ) -> Note {
        let n = author.withCString { authorPtr in
            remark.withCString { remarkPtr in
                xlsWorksheetNote(handle, row, column, authorPtr, remarkPtr, format?.handle)
            }
        }
        return Note(n!)
    }

    // MARK: - Formulas

    public func createFormula() -> Formula {
        Formula(xlsWorksheetFormula(handle))
    }

    @discardableResult
    public func formulaCell(
        row: UInt32, column: UInt32,
        formula: Formula,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetFormulaCell(handle, row, column, formula.handle, format?.handle)
        return Cell(c!)
    }

    @discardableResult
    public func formulaCellArray(
        row: UInt32, column: UInt32,
        formula: Formula,
        format: ExtendedFormat? = nil
    ) -> Cell {
        let c = xlsWorksheetFormulaCellArray(handle, row, column, formula.handle, format?.handle)
        return Cell(c!)
    }

    // MARK: - Range groups

    public func rangeGroup(
        row1: UInt32, column1: UInt32,
        row2: UInt32, column2: UInt32
    ) -> CellRange {
        let r = xlsWorksheetRangegroup(handle, row1, column1, row2, column2)
        return CellRange(r!)
    }

    // MARK: - Data validation

    public func validateCell(
        _ cell: Cell,
        options: ValidationOptions,
        condition1: Formula?,
        condition2: Formula?,
        promptTitle: String? = nil,
        promptText: String? = nil,
        errorTitle: String? = nil,
        errorText: String? = nil
    ) {
        withOptionalCStrings(promptTitle, promptText, errorTitle, errorText) {
            pt, ptxt, et, etxt in
            xlsWorksheetValidateCell(
                handle, cell.handle, options.rawValue,
                condition1?.handle, condition2?.handle,
                pt, ptxt, et, etxt
            )
        }
    }

    public func validateCellArea(
        upperLeft: Cell,
        lowerRight: Cell,
        options: ValidationOptions,
        condition1: Formula?,
        condition2: Formula?,
        promptTitle: String? = nil,
        promptText: String? = nil,
        errorTitle: String? = nil,
        errorText: String? = nil
    ) {
        withOptionalCStrings(promptTitle, promptText, errorTitle, errorText) {
            pt, ptxt, et, etxt in
            xlsWorksheetValidateCellArea(
                handle, upperLeft.handle, lowerRight.handle, options.rawValue,
                condition1?.handle, condition2?.handle,
                pt, ptxt, et, etxt
            )
        }
    }

    // MARK: - Hyperlinks

    public func setHyperLink(cell: Cell, url: String, mark: String? = nil) {
        url.withCString { urlPtr in
            if let mark = mark {
                mark.withCString { markPtr in
                    xlsWorksheetHyperLink(handle, cell.handle, urlPtr, markPtr)
                }
            } else {
                xlsWorksheetHyperLink(handle, cell.handle, urlPtr, nil)
            }
        }
    }
}

// MARK: - Helpers

private func withOptionalCStrings(
    _ s1: String?, _ s2: String?, _ s3: String?, _ s4: String?,
    body: (
        UnsafePointer<CChar>?, UnsafePointer<CChar>?,
        UnsafePointer<CChar>?, UnsafePointer<CChar>?
    ) -> Void
) {
    func withOpt(_ s: String?, _ f: (UnsafePointer<CChar>?) -> Void) {
        if let s { s.withCString { f($0) } } else { f(nil) }
    }
    withOpt(s1) { p1 in
        withOpt(s2) { p2 in
            withOpt(s3) { p3 in
                withOpt(s4) { p4 in
                    body(p1, p2, p3, p4)
                }
            }
        }
    }
}
