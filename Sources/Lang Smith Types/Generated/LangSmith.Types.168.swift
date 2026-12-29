public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsThreadStatsBucket: Hashable, Sendable, JSON.Coded {
        public var bucketStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completionCost: Double?
        public var completionCostDetails: [String: Double]?
        public var completionTokenDetails: [String: Int64]?
        public var completionTokens: Int64?
        public var errorRate: Double?
        public var firstTokenP50Seconds: Double?
        public var firstTokenP99Seconds: Double?
        public var latencyP50Seconds: Double?
        public var latencyP99Seconds: Double?
        public var medianTokens: Int64?
        public var promptCost: Double?
        public var promptCostDetails: [String: Double]?
        public var promptTokenDetails: [String: Int64]?
        public var promptTokens: Int64?
        public var streamingRate: Double?
        public var threadCount: Int64?
        public var threadFeedbackStats: [String: LangSmith.QueryRunFeedbackStat]?
        public var totalCost: Double?
        public var totalTokens: Int64?
        public var traceCount: Int64?

        public init(
            bucketStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completionCost: Double? = nil,
            completionCostDetails: [String: Double]? = nil,
            completionTokenDetails: [String: Int64]? = nil,
            completionTokens: Int64? = nil,
            errorRate: Double? = nil,
            firstTokenP50Seconds: Double? = nil,
            firstTokenP99Seconds: Double? = nil,
            latencyP50Seconds: Double? = nil,
            latencyP99Seconds: Double? = nil,
            medianTokens: Int64? = nil,
            promptCost: Double? = nil,
            promptCostDetails: [String: Double]? = nil,
            promptTokenDetails: [String: Int64]? = nil,
            promptTokens: Int64? = nil,
            streamingRate: Double? = nil,
            threadCount: Int64? = nil,
            threadFeedbackStats: [String: LangSmith.QueryRunFeedbackStat]? = nil,
            totalCost: Double? = nil,
            totalTokens: Int64? = nil,
            traceCount: Int64? = nil
        ) {
            self.bucketStartTime = bucketStartTime
            self.completionCost = completionCost
            self.completionCostDetails = completionCostDetails
            self.completionTokenDetails = completionTokenDetails
            self.completionTokens = completionTokens
            self.errorRate = errorRate
            self.firstTokenP50Seconds = firstTokenP50Seconds
            self.firstTokenP99Seconds = firstTokenP99Seconds
            self.latencyP50Seconds = latencyP50Seconds
            self.latencyP99Seconds = latencyP99Seconds
            self.medianTokens = medianTokens
            self.promptCost = promptCost
            self.promptCostDetails = promptCostDetails
            self.promptTokenDetails = promptTokenDetails
            self.promptTokens = promptTokens
            self.streamingRate = streamingRate
            self.threadCount = threadCount
            self.threadFeedbackStats = threadFeedbackStats
            self.totalCost = totalCost
            self.totalTokens = totalTokens
            self.traceCount = traceCount
        }
    }
}
