public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFeedbackScoreMetricPercentileParams: Hashable, Sendable, JSON.Coded {
        public var p: Double
        public var feedbackKey: String

        public init(p: Double, feedbackKey: String) {
            self.p = p
            self.feedbackKey = feedbackKey
        }
    }
}
