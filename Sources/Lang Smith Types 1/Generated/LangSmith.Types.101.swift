public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthAuthorizationServerMetadata: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: String?
        public var codeChallengeMethodsSupported: [String]?
        public var deviceAuthorizationEndpoint: String?
        public var grantTypesSupported: [String]?
        public var issuer: String?
        public var jwksUri: String?
        public var protectedResourcesSupported: [String]?
        public var registrationEndpoint: String?
        public var resourceParameterSupported: Bool?
        public var responseTypesSupported: [String]?
        public var revocationEndpoint: String?
        public var scopesSupported: [String]?
        public var tokenEndpoint: String?
        public var tokenEndpointAuthMethodsSupported: [String]?

        public init(
            authorizationEndpoint: String? = nil,
            codeChallengeMethodsSupported: [String]? = nil,
            deviceAuthorizationEndpoint: String? = nil,
            grantTypesSupported: [String]? = nil,
            issuer: String? = nil,
            jwksUri: String? = nil,
            protectedResourcesSupported: [String]? = nil,
            registrationEndpoint: String? = nil,
            resourceParameterSupported: Bool? = nil,
            responseTypesSupported: [String]? = nil,
            revocationEndpoint: String? = nil,
            scopesSupported: [String]? = nil,
            tokenEndpoint: String? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil
        ) {
            self.authorizationEndpoint = authorizationEndpoint
            self.codeChallengeMethodsSupported = codeChallengeMethodsSupported
            self.deviceAuthorizationEndpoint = deviceAuthorizationEndpoint
            self.grantTypesSupported = grantTypesSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.protectedResourcesSupported = protectedResourcesSupported
            self.registrationEndpoint = registrationEndpoint
            self.resourceParameterSupported = resourceParameterSupported
            self.responseTypesSupported = responseTypesSupported
            self.revocationEndpoint = revocationEndpoint
            self.scopesSupported = scopesSupported
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
        }
    }
}
