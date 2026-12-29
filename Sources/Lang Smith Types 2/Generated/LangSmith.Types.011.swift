public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tagging: Hashable, Sendable, JSON.Coded {
        public var tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resourceType: LangSmith.Tagging.ResourceType
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resourceType: LangSmith.Tagging.ResourceType,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.tagValueId = tagValueId
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.id = id
            self.createdAt = createdAt
        }
    }
}

extension LangSmith.Tagging.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent": .agent
            case "custom_app": .customApp
            case "dashboard": .dashboard
            case "dataset": .dataset
            case "deployment": .deployment
            case "evaluator": .evaluator
            case "experiment": .experiment
            case "fleet_integration": .fleetIntegration
            case "mcp_server": .mcpServer
            case "project": .project
            case "prompt": .prompt
            case "queue": .queue
            case "sandbox": .sandbox
            case "skill": .skill
            case "snapshot_name": .snapshotName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agent: "agent"
        case .customApp: "custom_app"
        case .dashboard: "dashboard"
        case .dataset: "dataset"
        case .deployment: "deployment"
        case .evaluator: "evaluator"
        case .experiment: "experiment"
        case .fleetIntegration: "fleet_integration"
        case .mcpServer: "mcp_server"
        case .project: "project"
        case .prompt: "prompt"
        case .queue: "queue"
        case .sandbox: "sandbox"
        case .skill: "skill"
        case .snapshotName: "snapshot_name"
        case .other(let value): value
        }
    }
}

extension LangSmith.Tagging {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case customApp
        case dashboard
        case dataset
        case deployment
        case evaluator
        case experiment
        case fleetIntegration
        case mcpServer
        case project
        case prompt
        case queue
        case sandbox
        case skill
        case snapshotName
        case other(String)
    }
}
