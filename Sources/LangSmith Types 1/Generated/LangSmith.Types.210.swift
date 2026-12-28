public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentRegistryEnvironment: Hashable, Sendable, JSON.Coded {
        public var agentId: String?
        public var environment: LangSmith.AgentsAgentRegistryEnvironment.Environment?
        public var id: String?
        public var tracerSessionId: String?
        public var tracerSessionName: String?

        public init(
            agentId: String? = nil,
            environment: LangSmith.AgentsAgentRegistryEnvironment.Environment? = nil,
            id: String? = nil,
            tracerSessionId: String? = nil,
            tracerSessionName: String? = nil
        ) {
            self.agentId = agentId
            self.environment = environment
            self.id = id
            self.tracerSessionId = tracerSessionId
            self.tracerSessionName = tracerSessionName
        }
    }
}

extension LangSmith.AgentsAgentRegistryEnvironment.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "development": .development
            case "staging": .staging
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .development: "development"
        case .staging: "staging"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentRegistryEnvironment {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case development
        case staging
        case production
        case other(String)
    }
}
