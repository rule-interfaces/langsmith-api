public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayPoliciesGatewayPolicyRecord: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var config: JSON?
        public var createdAt: String?
        public var createdBy: String?
        public var currentSpend: [LangSmith.GatewayPoliciesSpendUsage]?
        public var currentSpendUsd: Double?
        public var currentUsage: [LangSmith.GatewayPoliciesRateLimitUsage]?
        public var description: String?
        public var enabled: Bool?
        public var id: String?
        public var isSystemGenerated: Bool?
        public var name: String?
        public var organizationId: String?
        public var parentPolicyId: String?
        public var policyType: String?
        public var priority: Int64?
        public var subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]?
        public var updatedAt: String?

        public init(
            action: String? = nil,
            config: JSON? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            currentSpend: [LangSmith.GatewayPoliciesSpendUsage]? = nil,
            currentSpendUsd: Double? = nil,
            currentUsage: [LangSmith.GatewayPoliciesRateLimitUsage]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            isSystemGenerated: Bool? = nil,
            name: String? = nil,
            organizationId: String? = nil,
            parentPolicyId: String? = nil,
            policyType: String? = nil,
            priority: Int64? = nil,
            subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]? = nil,
            updatedAt: String? = nil
        ) {
            self.action = action
            self.config = config
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.currentSpend = currentSpend
            self.currentSpendUsd = currentSpendUsd
            self.currentUsage = currentUsage
            self.description = description
            self.enabled = enabled
            self.id = id
            self.isSystemGenerated = isSystemGenerated
            self.name = name
            self.organizationId = organizationId
            self.parentPolicyId = parentPolicyId
            self.policyType = policyType
            self.priority = priority
            self.subjectMatchers = subjectMatchers
            self.updatedAt = updatedAt
        }
    }
}
