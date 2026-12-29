public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Workspaces.Current.Secrets.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.WorkspacesListSecretsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Workspaces.Current.Secrets: HTTP.Interface {}

extension LangSmithContracts.API.V2.Workspaces.Current.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workspaces/current/secrets"
        HTTP.Query.form(LangSmithContracts.API.V2.Workspaces.Current.Secrets.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Workspaces.Current.Secrets {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Workspaces.Current.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var includeConfigs: Bool?

        public init(pageSize: Int64? = nil, cursor: String? = nil, includeConfigs: Bool? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.includeConfigs = includeConfigs
        }
    }
}
