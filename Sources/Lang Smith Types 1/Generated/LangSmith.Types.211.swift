public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsExampleFilterKeyCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: LangSmith.DatasetsExampleFilterKeyCondition.Operator
        public var value: JSON

        public init(operator: LangSmith.DatasetsExampleFilterKeyCondition.Operator, value: JSON) {
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension LangSmith.DatasetsExampleFilterKeyCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            case "contains": .contains
            case "not_contains": .notContains
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .contains: "contains"
        case .notContains: "not_contains"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension LangSmith.DatasetsExampleFilterKeyCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case contains
        case notContains
        case `in`
        case other(String)
    }
}
