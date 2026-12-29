public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentplatformAgentEnvironment: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var environment: LangSmith.AgentplatformAgentEnvironment.Environment
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tracerSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tracerSessionName: String
        public var identifier: String?
        public var runtimeBindings: [LangSmith.AgentplatformAgentRuntimeBinding]?

        public init(
            agentId: String,
            environment: LangSmith.AgentplatformAgentEnvironment.Environment,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tracerSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tracerSessionName: String,
            identifier: String? = nil,
            runtimeBindings: [LangSmith.AgentplatformAgentRuntimeBinding]? = nil
        ) {
            self.agentId = agentId
            self.environment = environment
            self.id = id
            self.tracerSessionId = tracerSessionId
            self.tracerSessionName = tracerSessionName
            self.identifier = identifier
            self.runtimeBindings = runtimeBindings
        }
    }
}

extension LangSmith.AgentplatformAgentEnvironment.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCAL": .local
            case "DEVELOPMENT": .development
            case "STAGING": .staging
            case "PRODUCTION": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "LOCAL"
        case .development: "DEVELOPMENT"
        case .staging: "STAGING"
        case .production: "PRODUCTION"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentplatformAgentEnvironment {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case development
        case staging
        case production
        case other(String)
    }
}
