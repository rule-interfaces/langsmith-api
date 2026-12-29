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

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var active: LangSmithContracts1.V1.Workspaces.Current.Members.Active { get }
            var pending: LangSmithContracts1.V1.Workspaces.Current.Members.Pending { get }
            var batch: LangSmithContracts1.V1.Workspaces.Current.Members.Batch { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.TenantMembers
            func create(_ request: LangSmithContracts1.V1.Workspaces.Current.Members.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Identity
            func update(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Workspaces.Current.Members.Request.Update) async throws(LangSmith.Failure) -> JSON
            func delete(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/members"
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/members"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Members.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Members.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.userId = userId
            self.orgIdentityId = orgIdentityId
            self.lsUserId = lsUserId
            self.readOnly = readOnly
            self.roleId = roleId
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var readOnly: Bool?

        public init(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, readOnly: Bool? = nil) {
            self.roleId = roleId
            self.readOnly = readOnly
        }
    }
}
