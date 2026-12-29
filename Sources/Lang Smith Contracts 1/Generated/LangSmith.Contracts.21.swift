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
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Workspaces.Current.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resource: Resource.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TagKeyWithValuesAndTaggings]
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tags/resource"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery.ResourceType
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery.ResourceType, resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery {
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
