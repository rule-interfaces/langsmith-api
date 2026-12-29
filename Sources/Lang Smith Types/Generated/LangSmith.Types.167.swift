public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsThreadListItem: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var feedbackStats: [String: LangSmith.QueryRunFeedbackStat]?
        public var firstInputs: String?
        public var firstTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastError: String?
        public var lastOutputs: String?
        public var lastTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var latencyP50: Double?
        public var latencyP99: Double?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var numErroredTurns: Int64?
        public var queryMetadata: JSON?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var totalCost: Double?
        public var totalCostDetails: [String: Double]?
        public var totalTokenDetails: [String: Int64]?
        public var totalTokens: Int64?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            count: Int64? = nil,
            feedbackStats: [String: LangSmith.QueryRunFeedbackStat]? = nil,
            firstInputs: String? = nil,
            firstTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil,
            lastOutputs: String? = nil,
            lastTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            latencyP50: Double? = nil,
            latencyP99: Double? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            numErroredTurns: Int64? = nil,
            queryMetadata: JSON? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalCost: Double? = nil,
            totalCostDetails: [String: Double]? = nil,
            totalTokenDetails: [String: Int64]? = nil,
            totalTokens: Int64? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.count = count
            self.feedbackStats = feedbackStats
            self.firstInputs = firstInputs
            self.firstTraceId = firstTraceId
            self.lastEndTime = lastEndTime
            self.lastError = lastError
            self.lastOutputs = lastOutputs
            self.lastTraceId = lastTraceId
            self.latencyP50 = latencyP50
            self.latencyP99 = latencyP99
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.numErroredTurns = numErroredTurns
            self.queryMetadata = queryMetadata
            self.startTime = startTime
            self.threadId = threadId
            self.totalCost = totalCost
            self.totalCostDetails = totalCostDetails
            self.totalTokenDetails = totalTokenDetails
            self.totalTokens = totalTokens
            self.traceId = traceId
        }
    }
}
