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

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shared: Shared.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Workspaces.Current.Shared.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.TenantShareTokensResponse
            func delete(_ request: LangSmithContracts1.V1.Workspaces.Current.Shared.Request.Delete) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Shared: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Shared.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/shared"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Shared.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Shared.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/shared"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Shared.Request.Delete.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Shared {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Shared.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Shared.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var unshareAll: Bool?

        public init(shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, unshareAll: Bool? = nil) {
            self.shareTokens = shareTokens
            self.unshareAll = unshareAll
        }
    }
}
