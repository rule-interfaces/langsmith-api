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
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs.Current.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Active: Active.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.OrgMemberIdentity]
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/members/active"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var emails: [String]?
        public var q: String?
        public var sortByDesc: Bool?
        public var lsUserIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var userIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var isDisabled: Bool?
        public var sortBy: LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.SortBy?
        public var needsOidcSsoSignIn: Bool?
        public var provisioningMethod: [LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.ProvisioningMethod]?
        public var groupLike: [String]?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            emails: [String]? = nil,
            q: String? = nil,
            sortByDesc: Bool? = nil,
            lsUserIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            userIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            isDisabled: Bool? = nil,
            sortBy: LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.SortBy? = nil,
            needsOidcSsoSignIn: Bool? = nil,
            provisioningMethod: [LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.ProvisioningMethod]? = nil,
            groupLike: [String]? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.emails = emails
            self.q = q
            self.sortByDesc = sortByDesc
            self.lsUserIds = lsUserIds
            self.userIds = userIds
            self.isDisabled = isDisabled
            self.sortBy = sortBy
            self.needsOidcSsoSignIn = needsOidcSsoSignIn
            self.provisioningMethod = provisioningMethod
            self.groupLike = groupLike
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.ProvisioningMethod {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case email
        case role
        case createdAt = "created_at"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery {
    public enum ProvisioningMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scim
        case samlJit = "saml:jit"
        case oidcJit = "oidc:jit"
        case ssoGroups = "sso_groups"
    }
}
