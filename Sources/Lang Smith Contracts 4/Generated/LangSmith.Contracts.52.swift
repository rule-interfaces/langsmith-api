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

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserGroups: UserGroups.Interface, Sendable {
        public protocol Interface {
            var accessPolicies: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies { get }
            var members: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members { get }
            var workspaceMembers: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers { get }
            var workspaces: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces { get }
            func list(_ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupsResponse
            func create(
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders, LangSmith.UserGroupsUserGroup>
            func get(userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroup
            func update(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroup
            func delete(userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.UserGroupsUserGroup.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.UserGroupsUserGroup.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var cursor: String?

        public init(
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil
        ) {
            self.workspaceId = workspaceId
            self.parentUserGroupId = parentUserGroupId
            self.identityId = identityId
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String, description: String? = nil, parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.description = description
            self.parentUserGroupId = parentUserGroupId
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var idpGroupName: String?
        public var idpSyncEnabled: Bool?
        public var name: String?

        public init(description: String? = nil, idpGroupName: String? = nil, idpSyncEnabled: Bool? = nil, name: String? = nil) {
            self.description = description
            self.idpGroupName = idpGroupName
            self.idpSyncEnabled = idpSyncEnabled
            self.name = name
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
