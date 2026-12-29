public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthOAuthClientListResponse: Hashable, Sendable, JSON.Coded {
        public var clients: [LangSmith.OauthOAuthClientView]?

        public init(clients: [LangSmith.OauthOAuthClientView]? = nil) {
            self.clients = clients
        }
    }
}
