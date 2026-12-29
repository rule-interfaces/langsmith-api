public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthOAuthClientView: Hashable, Sendable, JSON.Coded {
        public var allowedScopes: [String]?
        public var clientId: String?
        public var clientName: String?
        public var clientType: String?
        public var clientUri: String?
        public var createdAt: String?
        public var disabled: Bool?
        public var grantTypes: [String]?
        public var id: String?
        public var logoUri: String?
        public var policyUri: String?
        public var redirectUris: [String]?
        public var tosUri: String?
        public var updatedAt: String?

        public init(
            allowedScopes: [String]? = nil,
            clientId: String? = nil,
            clientName: String? = nil,
            clientType: String? = nil,
            clientUri: String? = nil,
            createdAt: String? = nil,
            disabled: Bool? = nil,
            grantTypes: [String]? = nil,
            id: String? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            redirectUris: [String]? = nil,
            tosUri: String? = nil,
            updatedAt: String? = nil
        ) {
            self.allowedScopes = allowedScopes
            self.clientId = clientId
            self.clientName = clientName
            self.clientType = clientType
            self.clientUri = clientUri
            self.createdAt = createdAt
            self.disabled = disabled
            self.grantTypes = grantTypes
            self.id = id
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.redirectUris = redirectUris
            self.tosUri = tosUri
            self.updatedAt = updatedAt
        }
    }
}
