public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RubricItemConditions: Hashable, Sendable, JSON.Coded {
        public var join: LangSmith.RubricItemConditions.Join
        public var rules: [LangSmith.RubricItemConditionRule]

        public init(join: LangSmith.RubricItemConditions.Join, rules: [LangSmith.RubricItemConditionRule]) {
            self.join = join
            self.rules = rules
        }
    }
}

extension LangSmith.RubricItemConditions.Join {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension LangSmith.RubricItemConditions {
    public enum Join: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case other(String)
    }
}
