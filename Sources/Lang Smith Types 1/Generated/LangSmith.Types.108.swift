public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthClientRegistrationResponse: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientIdIssuedAt: Int64?
        public var clientName: String?
        public var clientUri: String?
        public var grantTypes: [String]?
        public var logoUri: String?
        public var policyUri: String?
        public var redirectUris: [String]?
        public var responseTypes: [String]?
        public var tokenEndpointAuthMethod: String?
        public var tosUri: String?

        public init(
            clientId: String? = nil,
            clientIdIssuedAt: Int64? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            grantTypes: [String]? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            redirectUris: [String]? = nil,
            responseTypes: [String]? = nil,
            tokenEndpointAuthMethod: String? = nil,
            tosUri: String? = nil
        ) {
            self.clientId = clientId
            self.clientIdIssuedAt = clientIdIssuedAt
            self.clientName = clientName
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
        }
    }
}
