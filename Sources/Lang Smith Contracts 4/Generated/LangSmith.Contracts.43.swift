import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders, [LangSmith.OrgsOrgMemberEnriched]>
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/members"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders>, HTTP.Reply.JSON<[LangSmith.OrgsOrgMemberEnriched].Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders.self), HTTP.Reply.JSON([LangSmith.OrgsOrgMemberEnriched].coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var activeIs: Bool?
        public var pendingIs: Bool?
        public var nameLike: [String]?
        public var emailLike: [String]?
        public var workspaceNameLike: [String]?
        public var organizationRoleLike: [String]?
        public var workspaceRoleLike: [String]?
        public var provisioningMethod: [LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.ProvisioningMethod]?
        public var groupLike: [String]?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            activeIs: Bool? = nil,
            pendingIs: Bool? = nil,
            nameLike: [String]? = nil,
            emailLike: [String]? = nil,
            workspaceNameLike: [String]? = nil,
            organizationRoleLike: [String]? = nil,
            workspaceRoleLike: [String]? = nil,
            provisioningMethod: [LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.ProvisioningMethod]? = nil,
            groupLike: [String]? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.activeIs = activeIs
            self.pendingIs = pendingIs
            self.nameLike = nameLike
            self.emailLike = emailLike
            self.workspaceNameLike = workspaceNameLike
            self.organizationRoleLike = organizationRoleLike
            self.workspaceRoleLike = workspaceRoleLike
            self.provisioningMethod = provisioningMethod
            self.groupLike = groupLike
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMembersAnonymityRestricted: String?
        public var xMembersListAllWorkspaces: String?
        public var xPaginationTotal: String?

        public init(xMembersAnonymityRestricted: String? = nil, xMembersListAllWorkspaces: String? = nil, xPaginationTotal: String? = nil) {
            self.xMembersAnonymityRestricted = xMembersAnonymityRestricted
            self.xMembersListAllWorkspaces = xMembersListAllWorkspaces
            self.xPaginationTotal = xPaginationTotal
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.ProvisioningMethod {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery {
    public enum ProvisioningMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scim
        case samlJit = "saml:jit"
        case oidcJit = "oidc:jit"
        case ssoGroups = "sso_groups"
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders {
    public static var names: [String] { ["X-Members-Anonymity-Restricted", "X-Members-List-All-Workspaces", "X-Pagination-Total"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMembersAnonymityRestricted: values.xMembersAnonymityRestricted, xMembersListAllWorkspaces: values.xMembersListAllWorkspaces, xPaginationTotal: values.xPaginationTotal)
    }

    public var values: Values { .init(xMembersAnonymityRestricted: xMembersAnonymityRestricted, xMembersListAllWorkspaces: xMembersListAllWorkspaces, xPaginationTotal: xPaginationTotal) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Members-Anonymity-Restricted")
        public var xMembersAnonymityRestricted: String?
        @Named("X-Members-List-All-Workspaces")
        public var xMembersListAllWorkspaces: String?
        @Named("X-Pagination-Total")
        public var xPaginationTotal: String?

        public init(xMembersAnonymityRestricted: String? = nil, xMembersListAllWorkspaces: String? = nil, xPaginationTotal: String? = nil) {
            self.xMembersAnonymityRestricted = xMembersAnonymityRestricted
            self.xMembersListAllWorkspaces = xMembersListAllWorkspaces
            self.xPaginationTotal = xPaginationTotal
        }
    }
}
