public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogFederatedWorkload: Hashable, Sendable, JSON.Coded {
        public var federationRuleId: String
        public var serviceAccountId: String

        public init(federationRuleId: String, serviceAccountId: String) {
            self.federationRuleId = federationRuleId
            self.serviceAccountId = serviceAccountId
        }
    }
}
