public import Coder
import Form_IETF_RFC_4122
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

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var active: LangSmithContracts1.V1.Orgs.Current.Members.Active { get }
            var pending: LangSmithContracts1.V1.Orgs.Current.Members.Pending { get }
            var batch: LangSmithContracts1.V1.Orgs.Current.Members.Batch { get }
            var basic: LangSmithContracts1.V1.Orgs.Current.Members.Basic { get }
            var personalAccessTokens: LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationMembers
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.Members.Request.Create) async throws(LangSmith.Failure) -> LangSmith.PendingIdentity
            func update(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Orgs.Current.Members.Request.Update) async throws(LangSmith.Failure) -> JSON
            func delete(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/members"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/members"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Members.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Members.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceRoleName: String?
        public var password: String?
        public var fullName: String?

        public init(
            email: String,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceRoleName: String? = nil,
            password: String? = nil,
            fullName: String? = nil
        ) {
            self.email = email
            self.readOnly = readOnly
            self.roleId = roleId
            self.roleName = roleName
            self.workspaceIds = workspaceIds
            self.workspaceRoleId = workspaceRoleId
            self.workspaceRoleName = workspaceRoleName
            self.password = password
            self.fullName = fullName
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var fullName: String?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(password: String? = nil, fullName: String? = nil, roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.password = password
            self.fullName = fullName
            self.roleId = roleId
        }
    }
}
