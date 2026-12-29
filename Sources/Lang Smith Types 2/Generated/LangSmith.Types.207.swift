public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RubricItemConditionRule: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var op: LangSmith.RubricItemConditionRule.Op
        public var values: [Double]?

        public init(key: String, op: LangSmith.RubricItemConditionRule.Op, values: [Double]? = nil) {
            self.key = key
            self.op = op
            self.values = values
        }
    }
}

extension LangSmith.RubricItemConditionRule.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "is_one_of": .isOneOf
            case "is_empty": .isEmpty
            case "is_not_empty": .isNotEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .isOneOf: "is_one_of"
        case .isEmpty: "is_empty"
        case .isNotEmpty: "is_not_empty"
        case .other(let value): value
        }
    }
}

extension LangSmith.RubricItemConditionRule {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case isOneOf
        case isEmpty
        case isNotEmpty
        case other(String)
    }
}
