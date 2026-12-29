public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesCallback: Hashable, Sendable, JSON.Coded {
        public var ttlSeconds: Int64
        public var url: String
        public var attributionHeaders: [String]?
        public var fullRequest: Bool?
        public var matchHosts: [String]?
        public var requestHeaders: [LangSmith.SandboxesProxyHeader]?

        public init(
            ttlSeconds: Int64,
            url: String,
            attributionHeaders: [String]? = nil,
            fullRequest: Bool? = nil,
            matchHosts: [String]? = nil,
            requestHeaders: [LangSmith.SandboxesProxyHeader]? = nil
        ) {
            self.ttlSeconds = ttlSeconds
            self.url = url
            self.attributionHeaders = attributionHeaders
            self.fullRequest = fullRequest
            self.matchHosts = matchHosts
            self.requestHeaders = requestHeaders
        }
    }
}
