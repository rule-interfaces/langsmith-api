public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortParamsForRunsComparisonView: Hashable, Sendable, JSON.Coded {
        public var sortBy: String
        public var sortOrder: LangSmith.SortParamsForRunsComparisonView.SortOrder?

        public init(sortBy: String, sortOrder: LangSmith.SortParamsForRunsComparisonView.SortOrder? = nil) {
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension LangSmith.SortParamsForRunsComparisonView.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension LangSmith.SortParamsForRunsComparisonView {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
