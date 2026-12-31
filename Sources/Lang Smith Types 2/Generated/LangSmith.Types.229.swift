public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiProxyRewriteConfig: Hashable, Sendable, JSON.Coded {
        public var port: Int64
        public var credentials: LangSmith.SandboxapiProxyRewriteConfig.Credentials?
        public var host: String?
        public var sandbox: String?

        public init(port: Int64, credentials: LangSmith.SandboxapiProxyRewriteConfig.Credentials? = nil, host: String? = nil, sandbox: String? = nil) {
            self.port = port
            self.credentials = credentials
            self.host = host
            self.sandbox = sandbox
        }
    }
}

extension LangSmith.SandboxapiProxyRewriteConfig.Credentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strip": .strip
            case "redact": .redact
            case "keep": .keep
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strip: "strip"
        case .redact: "redact"
        case .keep: "keep"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiProxyRewriteConfig {
    public enum Credentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strip
        case redact
        case keep
        case other(String)
    }
}
