public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunsanalyticsMetricParams: Hashable, Sendable, JSON.Coded {
        public var bucketCount: Int64?
        public var feedbackKey: String?
        public var p: Double?

        public init(bucketCount: Int64? = nil, feedbackKey: String? = nil, p: Double? = nil) {
            self.bucketCount = bucketCount
            self.feedbackKey = feedbackKey
            self.p = p
        }
    }
}
