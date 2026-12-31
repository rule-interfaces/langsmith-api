public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsExampleFilterValueCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: LangSmith.DatasetsExampleFilterValueCondition.Operator
        public var value: String

        public init(operator: LangSmith.DatasetsExampleFilterValueCondition.Operator, value: String) {
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension LangSmith.DatasetsExampleFilterValueCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "not_contains": .notContains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .notContains: "not_contains"
        case .other(let value): value
        }
    }
}

extension LangSmith.DatasetsExampleFilterValueCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case notContains
        case other(String)
    }
}
