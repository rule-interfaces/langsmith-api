public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthOIDCProviderMetadata: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: String?
        public var claimsSupported: [String]?
        public var codeChallengeMethodsSupported: [String]?
        public var grantTypesSupported: [String]?
        public var idTokenSigningAlgValuesSupported: [String]?
        public var issuer: String?
        public var jwksUri: String?
        public var responseTypesSupported: [String]?
        public var scopesSupported: [String]?
        public var subjectTypesSupported: [String]?
        public var tokenEndpoint: String?
        public var tokenEndpointAuthMethodsSupported: [String]?
        public var userinfoEndpoint: String?

        public init(
            authorizationEndpoint: String? = nil,
            claimsSupported: [String]? = nil,
            codeChallengeMethodsSupported: [String]? = nil,
            grantTypesSupported: [String]? = nil,
            idTokenSigningAlgValuesSupported: [String]? = nil,
            issuer: String? = nil,
            jwksUri: String? = nil,
            responseTypesSupported: [String]? = nil,
            scopesSupported: [String]? = nil,
            subjectTypesSupported: [String]? = nil,
            tokenEndpoint: String? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil,
            userinfoEndpoint: String? = nil
        ) {
            self.authorizationEndpoint = authorizationEndpoint
            self.claimsSupported = claimsSupported
            self.codeChallengeMethodsSupported = codeChallengeMethodsSupported
            self.grantTypesSupported = grantTypesSupported
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.responseTypesSupported = responseTypesSupported
            self.scopesSupported = scopesSupported
            self.subjectTypesSupported = subjectTypesSupported
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
            self.userinfoEndpoint = userinfoEndpoint
        }
    }
}
