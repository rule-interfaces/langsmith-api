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

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts.API.V2.Workspaces.Current { get }
            func list(_ query: LangSmithContracts.API.V2.Workspaces.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.WorkspacesListWorkspacesResponse
        }
    }
}

extension LangSmithContracts.API.V2.Workspaces: HTTP.Interface {}

extension LangSmithContracts.API.V2.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workspaces"
        HTTP.Query.form(LangSmithContracts.API.V2.Workspaces.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Workspaces {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var includeDeleted: Bool?
        public var sortBy: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortOrder?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            includeDeleted: Bool? = nil,
            sortBy: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortOrder? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.includeDeleted = includeDeleted
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Workspaces.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case displayName = "display_name"
        case createdAt = "created_at"
    }
}

extension LangSmithContracts.API.V2.Workspaces.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
