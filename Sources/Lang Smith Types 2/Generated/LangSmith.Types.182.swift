public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsagePublicUserUsage: Hashable, Sendable, JSON.Coded {
        public var agentCount: Int64
        public var firstUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var runCount: Int64
        public var totalCost: Double
        public var userEmail: String
        public var lsUserId: String?

        public init(
            agentCount: Int64,
            firstUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runCount: Int64,
            totalCost: Double,
            userEmail: String,
            lsUserId: String? = nil
        ) {
            self.agentCount = agentCount
            self.firstUsed = firstUsed
            self.lastUsed = lastUsed
            self.runCount = runCount
            self.totalCost = totalCost
            self.userEmail = userEmail
            self.lsUserId = lsUserId
        }
    }
}
