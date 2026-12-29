public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsagePublicAgentUsage: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var firstUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var runCount: Int64
        public var totalCost: Double
        public var agentName: String?
        public var modelName: String?

        public init(
            agentId: String,
            firstUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runCount: Int64,
            totalCost: Double,
            agentName: String? = nil,
            modelName: String? = nil
        ) {
            self.agentId = agentId
            self.firstUsed = firstUsed
            self.lastUsed = lastUsed
            self.runCount = runCount
            self.totalCost = totalCost
            self.agentName = agentName
            self.modelName = modelName
        }
    }
}
