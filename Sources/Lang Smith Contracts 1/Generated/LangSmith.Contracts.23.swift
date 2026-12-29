public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var resource: LangSmithContracts1.V1.Workspaces.Current.Tags.Resource { get }
            var resources: LangSmithContracts1.V1.Workspaces.Current.Tags.Resources { get }
            func list(_ query: LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TagKeyWithValues]
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tags"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery.ResourceType?

        public init(resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery.ResourceType? = nil) {
            self.resourceType = resourceType
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent
        case customApp = "custom_app"
        case dashboard
        case dataset
        case deployment
        case evaluator
        case experiment
        case fleetIntegration = "fleet_integration"
        case mcpServer = "mcp_server"
        case project
        case prompt
        case queue
        case sandbox
        case skill
        case snapshotName = "snapshot_name"
    }
}
