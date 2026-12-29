public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Taggings: Taggings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TaggingsResponse]
            func create(_ request: LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Tagging
            func delete(taggingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/taggings"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/taggings"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/taggings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resourceType: LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create.ResourceType
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resourceType: LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create.ResourceType,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.tagValueId = tagValueId
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create.ResourceType {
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

extension LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create {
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
