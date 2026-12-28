public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneFleetOIDCSettings: Hashable, Sendable, JSON.Coded {
        public var audience: String
        public var emailClaim: String
        public var groupsClaim: String
        public var isEnabled: Bool
        public var issuerUrl: String
        public var provider: String
        public var subjectClaim: String
        public var tenantClaim: String
        public var tenantMappings: [String: String]

        public init(
            audience: String,
            emailClaim: String,
            groupsClaim: String,
            isEnabled: Bool,
            issuerUrl: String,
            provider: String,
            subjectClaim: String,
            tenantClaim: String,
            tenantMappings: [String: String]
        ) {
            self.audience = audience
            self.emailClaim = emailClaim
            self.groupsClaim = groupsClaim
            self.isEnabled = isEnabled
            self.issuerUrl = issuerUrl
            self.provider = provider
            self.subjectClaim = subjectClaim
            self.tenantClaim = tenantClaim
            self.tenantMappings = tenantMappings
        }
    }
}
