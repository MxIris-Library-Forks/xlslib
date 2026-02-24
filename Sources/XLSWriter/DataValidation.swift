/// Options for cell data validation, combined via bitwise OR.
///
/// Combine a validation type, an operator, and optional flags:
/// ```swift
/// let options: ValidationOptions = [.typeInteger, .opBetween, .showPromptIfSelected]
/// ```
public struct ValidationOptions: OptionSet, Sendable {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    // MARK: - Validation type (choose one)

    public static let typeAny = ValidationOptions(rawValue: 0x00)
    public static let typeInteger = ValidationOptions(rawValue: 0x01)
    public static let typeDecimal = ValidationOptions(rawValue: 0x02)
    public static let typeList = ValidationOptions(rawValue: 0x03)
    public static let typeDate = ValidationOptions(rawValue: 0x04)
    public static let typeTime = ValidationOptions(rawValue: 0x05)
    public static let typeLength = ValidationOptions(rawValue: 0x06)
    public static let typeFormula = ValidationOptions(rawValue: 0x07)

    // MARK: - Error style (choose one)

    public static let errorStop = ValidationOptions(rawValue: 0x00)
    public static let errorWarning = ValidationOptions(rawValue: 0x10)
    public static let errorInfo = ValidationOptions(rawValue: 0x20)

    // MARK: - Flags (combinable)

    public static let stringListInFormula = ValidationOptions(rawValue: 0x0080)
    public static let emptyOK = ValidationOptions(rawValue: 0x0100)
    public static let stringListSuppressDropdown = ValidationOptions(rawValue: 0x0200)
    public static let showPromptIfSelected = ValidationOptions(rawValue: 0x040000)
    public static let showErrorIfInvalid = ValidationOptions(rawValue: 0x080000)

    // MARK: - Comparison operator (choose one)

    public static let opBetween = ValidationOptions(rawValue: 0x000000)
    public static let opNotBetween = ValidationOptions(rawValue: 0x100000)
    public static let opEqual = ValidationOptions(rawValue: 0x200000)
    public static let opNotEqual = ValidationOptions(rawValue: 0x300000)
    public static let opGreaterThan = ValidationOptions(rawValue: 0x400000)
    public static let opLessThan = ValidationOptions(rawValue: 0x500000)
    public static let opGreaterOrEqual = ValidationOptions(rawValue: 0x600000)
    public static let opLessOrEqual = ValidationOptions(rawValue: 0x700000)
}
