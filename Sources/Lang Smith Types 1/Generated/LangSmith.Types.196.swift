public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFeedbackScoreMetricScalarParams: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String

        public init(feedbackKey: String) {
            self.feedbackKey = feedbackKey
        }
    }
}
