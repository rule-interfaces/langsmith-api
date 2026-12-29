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
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Workspaces.Current.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.PendingIdentity]
            func update(
                identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.PendingIdentity
            func delete(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/members/pending"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pending"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pending"
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var emails: [String]?
        public var q: String?
        public var sortByDesc: Bool?
        public var sortBy: LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery.SortBy?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            emails: [String]? = nil,
            q: String? = nil,
            sortByDesc: Bool? = nil,
            sortBy: LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.emails = emails
            self.q = q
            self.sortByDesc = sortByDesc
            self.sortBy = sortBy
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?

        public init(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, roleName: String? = nil) {
            self.roleId = roleId
            self.roleName = roleName
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case email
        case role
        case createdAt = "created_at"
    }
}
