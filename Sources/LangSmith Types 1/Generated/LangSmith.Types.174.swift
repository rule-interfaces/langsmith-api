public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentTracing: Hashable, Sendable, JSON.Coded {
        public var mode: LangSmith.AgentsAgentTracing.Mode?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var projectName: String?

        public init(mode: LangSmith.AgentsAgentTracing.Mode? = nil, projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, projectName: String? = nil) {
            self.mode = mode
            self.projectId = projectId
            self.projectName = projectName
        }
    }
}

extension LangSmith.AgentsAgentTracing.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dedicated": .dedicated
            case "fleet": .fleet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dedicated: "dedicated"
        case .fleet: "fleet"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentTracing {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dedicated
        case fleet
        case other(String)
    }
}
