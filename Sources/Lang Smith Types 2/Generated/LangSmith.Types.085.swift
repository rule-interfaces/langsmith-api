public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthOAuthClientCredentialsResponse: Hashable, Sendable, JSON.Coded {
        public var client: LangSmith.OauthOAuthClientView?
        public var clientSecret: String?

        public init(client: LangSmith.OauthOAuthClientView? = nil, clientSecret: String? = nil) {
            self.client = client
            self.clientSecret = clientSecret
        }
    }
}
