public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            func list(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupWorkspaceGrantsResponse
            func create(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders, LangSmith.UserGroupsUserGroupWorkspaceGrant>
            func get(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupWorkspaceGrant
            func update(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupWorkspaceGrant
            func delete(userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspaces"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspaces"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders>,
                HTTP.Reply.JSON<LangSmith.UserGroupsUserGroupWorkspaceGrant.Codec>
            >,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(LangSmith.UserGroupsUserGroupWorkspaceGrant.coder)
            ),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "workspaces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.roleId = roleId
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.roleId = roleId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
