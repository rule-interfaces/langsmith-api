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

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupMembersResponse
            func create(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsAddUserGroupMembersResponse
            func delete(userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "members"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "members"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request {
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

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identityIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(identityIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.identityIds = identityIds
        }
    }
}
