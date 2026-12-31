public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunGroupStats: Hashable, Sendable, JSON.Coded {
        public var groupCount: Int64
        public var runCount: Int64?
        public var latencyP50: Double?
        public var latencyP99: Double?
        public var firstTokenP50: Double?
        public var firstTokenP99: Double?
        public var totalTokens: Int64?
        public var promptTokens: Int64?
        public var completionTokens: Int64?
        public var medianTokens: Int64?
        public var completionTokensP50: Int64?
        public var promptTokensP50: Int64?
        public var tokensP99: Int64?
        public var completionTokensP99: Int64?
        public var promptTokensP99: Int64?
        public var lastRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedbackStats: JSON?
        public var runFacets: [JSON]?
        public var errorRate: Double?
        public var streamingRate: Double?
        public var totalCost: Double?
        public var promptCost: Double?
        public var completionCost: Double?
        public var costP50: Double?
        public var costP99: Double?
        public var promptTokenDetails: JSON?
        public var completionTokenDetails: JSON?
        public var promptCostDetails: JSON?
        public var completionCostDetails: JSON?

        public init(
            groupCount: Int64,
            runCount: Int64? = nil,
            latencyP50: Double? = nil,
            latencyP99: Double? = nil,
            firstTokenP50: Double? = nil,
            firstTokenP99: Double? = nil,
            totalTokens: Int64? = nil,
            promptTokens: Int64? = nil,
            completionTokens: Int64? = nil,
            medianTokens: Int64? = nil,
            completionTokensP50: Int64? = nil,
            promptTokensP50: Int64? = nil,
            tokensP99: Int64? = nil,
            completionTokensP99: Int64? = nil,
            promptTokensP99: Int64? = nil,
            lastRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedbackStats: JSON? = nil,
            runFacets: [JSON]? = nil,
            errorRate: Double? = nil,
            streamingRate: Double? = nil,
            totalCost: Double? = nil,
            promptCost: Double? = nil,
            completionCost: Double? = nil,
            costP50: Double? = nil,
            costP99: Double? = nil,
            promptTokenDetails: JSON? = nil,
            completionTokenDetails: JSON? = nil,
            promptCostDetails: JSON? = nil,
            completionCostDetails: JSON? = nil
        ) {
            self.groupCount = groupCount
            self.runCount = runCount
            self.latencyP50 = latencyP50
            self.latencyP99 = latencyP99
            self.firstTokenP50 = firstTokenP50
            self.firstTokenP99 = firstTokenP99
            self.totalTokens = totalTokens
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.medianTokens = medianTokens
            self.completionTokensP50 = completionTokensP50
            self.promptTokensP50 = promptTokensP50
            self.tokensP99 = tokensP99
            self.completionTokensP99 = completionTokensP99
            self.promptTokensP99 = promptTokensP99
            self.lastRunStartTime = lastRunStartTime
            self.feedbackStats = feedbackStats
            self.runFacets = runFacets
            self.errorRate = errorRate
            self.streamingRate = streamingRate
            self.totalCost = totalCost
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.costP50 = costP50
            self.costP99 = costP99
            self.promptTokenDetails = promptTokenDetails
            self.completionTokenDetails = completionTokenDetails
            self.promptCostDetails = promptCostDetails
            self.completionCostDetails = completionCostDetails
        }
    }
}
