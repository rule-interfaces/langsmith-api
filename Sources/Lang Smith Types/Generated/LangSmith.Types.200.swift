public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEnrichments: Hashable, Sendable, JSON.Coded {
        public var requestMethod: String?
        public var requestPath: String?
        public var clientHost: String?
        public var clientPort: Int64?
        public var xForwardedFor: String?
        public var responseStatusCode: Int64?
        public var resourceIds: [String]?
        public var workspaceIds: [String]?
        public var resourceOwnerLsUserId: String?
        public var delegatedFromSandboxId: String?
        public var delegatedFromFunctionId: String?
        public var federatedWorkload: LangSmith.AuditLogFederatedWorkload?
        public var durationMilliseconds: Int64?
        public var userAgent: String?
        public var toolName: String?
        public var caller: String?
        public var isToolError: Bool?
        public var simulation: LangSmith.AuditLogEnrichments.Simulation?
        public var gateway: LangSmith.AuditLogGateway?
        public var upstream: LangSmith.AuditLogUpstream?
        public var server: LangSmith.AuditLogServer?
        public var workloadTokenExchange: LangSmith.AuditLogWorkloadTokenExchange?
        public var agentAccessToken: LangSmith.AuditLogAgentAccessToken?
        public var federatedAgentAccessToken: LangSmith.AuditLogFederatedAgentAccessToken?
        public var sandboxCluster: LangSmith.AuditLogSandboxCluster?
        public var agentCheck: LangSmith.AuditLogAgentCheck?
        public var ssoProvisioning: LangSmith.AuditLogSSOProvisioning?

        @inline(never)
        public init(
            requestMethod: String? = nil,
            requestPath: String? = nil,
            clientHost: String? = nil,
            clientPort: Int64? = nil,
            xForwardedFor: String? = nil,
            responseStatusCode: Int64? = nil,
            resourceIds: [String]? = nil,
            workspaceIds: [String]? = nil,
            resourceOwnerLsUserId: String? = nil,
            delegatedFromSandboxId: String? = nil,
            delegatedFromFunctionId: String? = nil,
            federatedWorkload: LangSmith.AuditLogFederatedWorkload? = nil,
            durationMilliseconds: Int64? = nil,
            userAgent: String? = nil,
            toolName: String? = nil,
            caller: String? = nil,
            isToolError: Bool? = nil,
            simulation: LangSmith.AuditLogEnrichments.Simulation? = nil,
            gateway: LangSmith.AuditLogGateway? = nil,
            upstream: LangSmith.AuditLogUpstream? = nil,
            server: LangSmith.AuditLogServer? = nil,
            workloadTokenExchange: LangSmith.AuditLogWorkloadTokenExchange? = nil,
            agentAccessToken: LangSmith.AuditLogAgentAccessToken? = nil,
            federatedAgentAccessToken: LangSmith.AuditLogFederatedAgentAccessToken? = nil,
            sandboxCluster: LangSmith.AuditLogSandboxCluster? = nil,
            agentCheck: LangSmith.AuditLogAgentCheck? = nil,
            ssoProvisioning: LangSmith.AuditLogSSOProvisioning? = nil
        ) {
            self.requestMethod = requestMethod
            self.requestPath = requestPath
            self.clientHost = clientHost
            self.clientPort = clientPort
            self.xForwardedFor = xForwardedFor
            self.responseStatusCode = responseStatusCode
            self.resourceIds = resourceIds
            self.workspaceIds = workspaceIds
            self.resourceOwnerLsUserId = resourceOwnerLsUserId
            self.delegatedFromSandboxId = delegatedFromSandboxId
            self.delegatedFromFunctionId = delegatedFromFunctionId
            self.federatedWorkload = federatedWorkload
            self.durationMilliseconds = durationMilliseconds
            self.userAgent = userAgent
            self.toolName = toolName
            self.caller = caller
            self.isToolError = isToolError
            self.simulation = simulation
            self.gateway = gateway
            self.upstream = upstream
            self.server = server
            self.workloadTokenExchange = workloadTokenExchange
            self.agentAccessToken = agentAccessToken
            self.federatedAgentAccessToken = federatedAgentAccessToken
            self.sandboxCluster = sandboxCluster
            self.agentCheck = agentCheck
            self.ssoProvisioning = ssoProvisioning
        }
    }
}

extension LangSmith.AuditLogEnrichments.Simulation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "run": .run
            case "check": .check
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .run: "run"
        case .check: "check"
        case .other(let value): value
        }
    }
}

extension LangSmith.AuditLogEnrichments {
    public enum Simulation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case check
        case other(String)
    }
}
