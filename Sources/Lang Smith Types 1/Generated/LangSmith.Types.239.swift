public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogAgentCheck: Hashable, Sendable, JSON.Coded {
        public var outcome: String
        public var foundBy: String?
        public var lsAgentId: String?
        public var lsAgentUuid: String?
        public var lsEnvironmentId: String?
        public var lsEnv: String?
        public var lsServiceAccountId: String?
        public var lsFederationRuleId: String?
        public var lsUserId: String?

        public init(
            outcome: String,
            foundBy: String? = nil,
            lsAgentId: String? = nil,
            lsAgentUuid: String? = nil,
            lsEnvironmentId: String? = nil,
            lsEnv: String? = nil,
            lsServiceAccountId: String? = nil,
            lsFederationRuleId: String? = nil,
            lsUserId: String? = nil
        ) {
            self.outcome = outcome
            self.foundBy = foundBy
            self.lsAgentId = lsAgentId
            self.lsAgentUuid = lsAgentUuid
            self.lsEnvironmentId = lsEnvironmentId
            self.lsEnv = lsEnv
            self.lsServiceAccountId = lsServiceAccountId
            self.lsFederationRuleId = lsFederationRuleId
            self.lsUserId = lsUserId
        }
    }
}
