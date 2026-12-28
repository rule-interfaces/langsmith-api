public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRunFeedbackStat: Hashable, Sendable, JSON.Coded {
        public var avg: Double?
        public var comments: [String]?
        public var containsThreadFeedback: Bool?
        public var errors: Int64?
        public var max: Double?
        public var min: Double?
        public var n: Int64?
        public var sources: [JSON]?
        public var stdev: Double?
        public var values: [String: Int64]?

        public init(
            avg: Double? = nil,
            comments: [String]? = nil,
            containsThreadFeedback: Bool? = nil,
            errors: Int64? = nil,
            max: Double? = nil,
            min: Double? = nil,
            n: Int64? = nil,
            sources: [JSON]? = nil,
            stdev: Double? = nil,
            values: [String: Int64]? = nil
        ) {
            self.avg = avg
            self.comments = comments
            self.containsThreadFeedback = containsThreadFeedback
            self.errors = errors
            self.max = max
            self.min = min
            self.n = n
            self.sources = sources
            self.stdev = stdev
            self.values = values
        }
    }
}
