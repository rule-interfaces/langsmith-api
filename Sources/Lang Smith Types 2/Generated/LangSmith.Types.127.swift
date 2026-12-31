public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesCommandExitWebhook: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [String: String]?
        public var metadata: JSON?

        public init(url: String, headers: [String: String]? = nil, metadata: JSON? = nil) {
            self.url = url
            self.headers = headers
            self.metadata = metadata
        }
    }
}
