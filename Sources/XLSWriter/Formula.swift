import Cxlslib

/// An RPN formula stack for building cell formulas.
///
/// Create via ``Sheet/createFormula()``, push operands/operators onto the stack,
/// then apply it to a cell via ``Sheet/formulaCell(row:column:formula:format:)``.
public struct Formula {
    let handle: OpaquePointer

    init(_ handle: OpaquePointer) {
        self.handle = handle
    }

    // MARK: - Push operands

    public func pushBoolean(_ value: Bool) {
        xlsFormulaPushBoolean(handle, value)
    }

    public func pushMissingArgument() {
        xlsFormulaPushMissingArgument(handle)
    }

    public func pushError(_ value: UInt8) {
        xlsFormulaPushError(handle, value)
    }

    public func pushInteger(_ value: Int32) {
        xlsFormulaPushNumberInt(handle, value)
    }

    public func pushDouble(_ value: Double) {
        xlsFormulaPushNumberDbl(handle, value)
    }

    public func pushNumberArray(_ values: [Double]) {
        var copy = values
        copy.withUnsafeMutableBufferPointer { buf in
            xlsFormulaPushNumberArray(handle, buf.baseAddress, buf.count)
        }
    }

    public func pushText(_ text: String) {
        text.withCString { xlsFormulaPushText(handle, $0) }
    }

    public func pushCharacterArray(_ text: String, count: Int) {
        text.withCString { xlsFormulaPushCharacterArray(handle, $0, count) }
    }

    public func pushTextArray(_ texts: [String]) {
        var pointers: [UnsafePointer<CChar>?] = []
        pointers.reserveCapacity(texts.count)
        // Recursively nest withCString calls so all pointers are valid simultaneously.
        func recurse(_ index: Int) {
            if index == texts.count {
                pointers.withUnsafeMutableBufferPointer { buf in
                    xlsFormulaPushTextArray(handle, buf.baseAddress, texts.count)
                }
            } else {
                texts[index].withCString { cStr in
                    pointers.append(cStr)
                    recurse(index + 1)
                    pointers.removeLast()
                }
            }
        }
        recurse(0)
    }

    // MARK: - Push operators

    public func pushOperator(_ op: FormulaOperator) {
        xlsFormulaPushOperator(handle, op.cValue)
    }

    // MARK: - Cell references

    public func pushCellReference(_ cell: Cell, mode: CellAddressMode) {
        xlsFormulaPushCellReference(handle, cell.handle, mode.cValue)
    }

    public func pushCellAreaReference(
        upperLeft: Cell,
        lowerRight: Cell,
        mode: CellAddressMode
    ) {
        xlsFormulaPushCellAreaReference(handle, upperLeft.handle, lowerRight.handle, mode.cValue)
    }

    public func pushCellReference(
        _ cell: Cell,
        mode: CellAddressMode,
        opClass: CellOperationClass
    ) {
        xlsFormulaPushCellReferenceC(handle, cell.handle, mode.cValue, opClass.cValue)
    }

    public func pushCellAreaReference(
        upperLeft: Cell,
        lowerRight: Cell,
        mode: CellAddressMode,
        opClass: CellOperationClass
    ) {
        xlsFormulaPushCellAreaReferenceC(
            handle, upperLeft.handle, lowerRight.handle, mode.cValue, opClass.cValue
        )
    }

    // MARK: - Functions

    public func pushFunction(_ function: FormulaFunction) {
        xlsFormulaPushFunction(handle, function.cValue)
    }

    public func pushFunction(_ function: FormulaFunction, argCount: Int) {
        xlsFormulaPushFunctionV(handle, function.cValue, argCount)
    }

    public func pushFunction(
        _ function: FormulaFunction,
        opClass: CellOperationClass
    ) {
        xlsFormulaPushFunctionC(handle, function.cValue, opClass.cValue)
    }

    public func pushFunction(
        _ function: FormulaFunction,
        argCount: Int,
        opClass: CellOperationClass
    ) {
        xlsFormulaPushFunctionVC(handle, function.cValue, argCount, opClass.cValue)
    }
}
