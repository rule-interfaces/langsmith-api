public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFeedbackScoreMetricPercentile: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.CustomChartFeedbackScoreMetricPercentile.TypeValue
        public let field: LangSmith.CustomChartFeedbackScoreMetricPercentile.Field
        public var params: LangSmith.CustomChartFeedbackScoreMetricPercentileParams
        public var filter: String?

        public init(params: LangSmith.CustomChartFeedbackScoreMetricPercentileParams, filter: String? = nil) {
            self.params = params
            self.filter = filter
            self.type = .percentile
            self.field = .feedbackScore
        }

        private init(
            type: LangSmith.CustomChartFeedbackScoreMetricPercentile.TypeValue,
            field: LangSmith.CustomChartFeedbackScoreMetricPercentile.Field,
            params: LangSmith.CustomChartFeedbackScoreMetricPercentileParams,
            filter: String?
        ) {
            self.type = type
            self.field = field
            self.params = params
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartFeedbackScoreMetricPercentile.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFeedbackScoreMetricPercentile.Field {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFeedbackScoreMetricPercentile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentile
    }
}

extension LangSmith.CustomChartFeedbackScoreMetricPercentile {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feedbackScore = "feedback_score"
    }
}
