public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var aws: LangSmith.SandboxesProxyAWSConfig?
        public var azure: LangSmith.SandboxesProxyAzureConfig?
        public var description: String?
        public var enabled: Bool?
        public var envVars: [String: String]?
        public var gcp: LangSmith.SandboxesProxyGCPConfig?
        public var headers: [LangSmith.SandboxesProxyHeader]?
        public var matchHeaders: [String]?
        public var matchHosts: [String]?
        public var matchPaths: [String]?
        public var matchPort: Int64?
        public var matchScheme: String?
        public var relayId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rewrite: LangSmith.SandboxapiProxyRewriteConfig?
        public var type: String?

        public init(
            name: String,
            aws: LangSmith.SandboxesProxyAWSConfig? = nil,
            azure: LangSmith.SandboxesProxyAzureConfig? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            envVars: [String: String]? = nil,
            gcp: LangSmith.SandboxesProxyGCPConfig? = nil,
            headers: [LangSmith.SandboxesProxyHeader]? = nil,
            matchHeaders: [String]? = nil,
            matchHosts: [String]? = nil,
            matchPaths: [String]? = nil,
            matchPort: Int64? = nil,
            matchScheme: String? = nil,
            relayId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rewrite: LangSmith.SandboxapiProxyRewriteConfig? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.aws = aws
            self.azure = azure
            self.description = description
            self.enabled = enabled
            self.envVars = envVars
            self.gcp = gcp
            self.headers = headers
            self.matchHeaders = matchHeaders
            self.matchHosts = matchHosts
            self.matchPaths = matchPaths
            self.matchPort = matchPort
            self.matchScheme = matchScheme
            self.relayId = relayId
            self.rewrite = rewrite
            self.type = type
        }
    }
}
