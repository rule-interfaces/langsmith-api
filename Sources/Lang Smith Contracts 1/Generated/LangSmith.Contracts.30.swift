public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension LangSmithContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts1.V1.Workspaces.Current { get }
            var pending: LangSmithContracts1.V1.Workspaces.Pending { get }
            func list(_ query: LangSmithContracts1.V1.Workspaces.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TenantForUser]
            func create(_ request: LangSmithContracts1.V1.Workspaces.Request.Create) async throws(LangSmith.Failure) -> LangSmith.TenantForUser
            func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts1.V1.Workspaces.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.TenantForUser
            func update(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Workspaces.Request.Update) async throws(LangSmith.Failure) -> LangSmith.TenantForUser
            func delete(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Workspaces: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/workspaces/pending")
        "api/v1/workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?
        public var dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(includeDeleted: Bool? = nil, dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.includeDeleted = includeDeleted
            self.dataPlaneId = dataPlaneId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tenantHandle: String?

        public init(displayName: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, tenantHandle: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.tenantHandle = tenantHandle
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?
        public var dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(includeDeleted: Bool? = nil, dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.includeDeleted = includeDeleted
            self.dataPlaneId = dataPlaneId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
        }
    }
}
