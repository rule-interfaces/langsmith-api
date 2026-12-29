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
    public struct AccessPolicies: AccessPolicies.Interface, Sendable {
        public protocol Interface {
            func list(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupAccessPoliciesResponse
            func create(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.Create
            ) async throws(LangSmith.Failure)
                -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders, LangSmith.UserGroupsUserGroupAccessPolicy>
            func delete(
                userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.DeleteQuery
            ) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access-policies"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access-policies"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders>,
                HTTP.Reply.JSON<LangSmith.UserGroupsUserGroupAccessPolicy.Codec>
            >,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(LangSmith.UserGroupsUserGroupAccessPolicy.coder)
            ),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/user-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request {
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

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.accessPolicyId = accessPolicyId
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
