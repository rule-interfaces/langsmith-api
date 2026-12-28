public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicAuthResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String

        public init(accessToken: String) {
            self.accessToken = accessToken
        }
    }
}
