public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTraceAggregates: Hashable, Sendable, JSON.Coded {
        public var firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalCost: Double?
        public var totalTokens: Int64?

        public init(firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, totalCost: Double? = nil, totalTokens: Int64? = nil) {
            self.firstTokenTime = firstTokenTime
            self.totalCost = totalCost
            self.totalTokens = totalTokens
        }
    }
}
