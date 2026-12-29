public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentBackend: Hashable, Sendable, JSON.Coded {
        public var computerEnvironment: LangSmith.AgentsComputerEnvironmentReference?
        public var sandboxConfig: LangSmith.AgentsSandboxConfig?
        public var type: LangSmith.AgentsAgentBackend.TypeValue?

        public init(
            computerEnvironment: LangSmith.AgentsComputerEnvironmentReference? = nil,
            sandboxConfig: LangSmith.AgentsSandboxConfig? = nil,
            type: LangSmith.AgentsAgentBackend.TypeValue? = nil
        ) {
            self.computerEnvironment = computerEnvironment
            self.sandboxConfig = sandboxConfig
            self.type = type
        }
    }
}

extension LangSmith.AgentsAgentBackend.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "state": .state
            case "sandbox": .sandbox
            case "computer_environment": .computerEnvironment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .state: "state"
        case .sandbox: "sandbox"
        case .computerEnvironment: "computer_environment"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentBackend {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case sandbox
        case computerEnvironment
        case other(String)
    }
}
