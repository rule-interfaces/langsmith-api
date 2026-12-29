public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesEvidence: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.IssuesEvidence.TypeValue
        public var series: LangSmith.IssuesSeriesEvidence?

        public init(series: LangSmith.IssuesSeriesEvidence? = nil) {
            self.series = series
            self.type = .series
        }

        private init(type: LangSmith.IssuesEvidence.TypeValue, series: LangSmith.IssuesSeriesEvidence?) {
            self.type = type
            self.series = series
        }
    }
}

extension LangSmith.IssuesEvidence.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.IssuesEvidence {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case series
    }
}
