public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct OCSFEndpoint: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var port: Int64?
        public var intermediateIps: [String]?

        public init(ip: String? = nil, port: Int64? = nil, intermediateIps: [String]? = nil) {
            self.ip = ip
            self.port = port
            self.intermediateIps = intermediateIps
        }
    }
}
