public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthAuthorizedAppView: Hashable, Sendable, JSON.Coded {
        public var authorizedAt: String?
        public var clientId: String?
        public var clientName: String?
        public var clientUri: String?
        public var logoUri: String?
        public var scopes: [String]?

        public init(authorizedAt: String? = nil, clientId: String? = nil, clientName: String? = nil, clientUri: String? = nil, logoUri: String? = nil, scopes: [String]? = nil) {
            self.authorizedAt = authorizedAt
            self.clientId = clientId
            self.clientName = clientName
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.scopes = scopes
        }
    }
}
