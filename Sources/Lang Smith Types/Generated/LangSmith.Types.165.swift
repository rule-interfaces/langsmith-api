public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyOutbound: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var interceptHttps: Bool?
        public var requestHeaders: [LangSmith.SandboxesProxyHeader]?
        public var timeoutSeconds: Int64?
        public var ttlSeconds: Int64?

        public init(url: String, interceptHttps: Bool? = nil, requestHeaders: [LangSmith.SandboxesProxyHeader]? = nil, timeoutSeconds: Int64? = nil, ttlSeconds: Int64? = nil) {
            self.url = url
            self.interceptHttps = interceptHttps
            self.requestHeaders = requestHeaders
            self.timeoutSeconds = timeoutSeconds
            self.ttlSeconds = ttlSeconds
        }
    }
}
