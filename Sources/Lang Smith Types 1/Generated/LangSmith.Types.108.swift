public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthTokenResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var expiresIn: Int64?
        public var idToken: String?
        public var issuedTokenType: String?
        public var refreshExpiresAt: Int64?
        public var refreshToken: String?
        public var tokenType: String?
        public var workspaceId: String?

        public init(
            accessToken: String? = nil,
            expiresIn: Int64? = nil,
            idToken: String? = nil,
            issuedTokenType: String? = nil,
            refreshExpiresAt: Int64? = nil,
            refreshToken: String? = nil,
            tokenType: String? = nil,
            workspaceId: String? = nil
        ) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.idToken = idToken
            self.issuedTokenType = issuedTokenType
            self.refreshExpiresAt = refreshExpiresAt
            self.refreshToken = refreshToken
            self.tokenType = tokenType
            self.workspaceId = workspaceId
        }
    }
}
