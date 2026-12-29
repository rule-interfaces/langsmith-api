public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunRulesWebhook: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [String: String]?

        public init(url: String, headers: [String: String]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
