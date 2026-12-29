public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsQuerySingleThreadStatsResponseBody: Hashable, Sendable, JSON.Coded {
        public var completionCost: Double?
        public var completionCostDetails: LangSmith.QueryRunCompletionCostDetails?
        public var completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails?
        public var completionTokens: Int64?
        public var feedbackStats: [String: LangSmith.QueryRunFeedbackStat]?
        public var firstStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var latencyP50Seconds: Double?
        public var latencyP99Seconds: Double?
        public var promptCost: Double?
        public var promptCostDetails: LangSmith.QueryRunPromptCostDetails?
        public var promptTokenDetails: LangSmith.QueryRunPromptTokenDetails?
        public var promptTokens: Int64?
        public var totalCost: Double?
        public var totalTokens: Int64?
        public var turns: Int64?

        public init(
            completionCost: Double? = nil,
            completionCostDetails: LangSmith.QueryRunCompletionCostDetails? = nil,
            completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails? = nil,
            completionTokens: Int64? = nil,
            feedbackStats: [String: LangSmith.QueryRunFeedbackStat]? = nil,
            firstStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latencyP50Seconds: Double? = nil,
            latencyP99Seconds: Double? = nil,
            promptCost: Double? = nil,
            promptCostDetails: LangSmith.QueryRunPromptCostDetails? = nil,
            promptTokenDetails: LangSmith.QueryRunPromptTokenDetails? = nil,
            promptTokens: Int64? = nil,
            totalCost: Double? = nil,
            totalTokens: Int64? = nil,
            turns: Int64? = nil
        ) {
            self.completionCost = completionCost
            self.completionCostDetails = completionCostDetails
            self.completionTokenDetails = completionTokenDetails
            self.completionTokens = completionTokens
            self.feedbackStats = feedbackStats
            self.firstStartTime = firstStartTime
            self.lastEndTime = lastEndTime
            self.lastStartTime = lastStartTime
            self.latencyP50Seconds = latencyP50Seconds
            self.latencyP99Seconds = latencyP99Seconds
            self.promptCost = promptCost
            self.promptCostDetails = promptCostDetails
            self.promptTokenDetails = promptTokenDetails
            self.promptTokens = promptTokens
            self.totalCost = totalCost
            self.totalTokens = totalTokens
            self.turns = turns
        }
    }
}
