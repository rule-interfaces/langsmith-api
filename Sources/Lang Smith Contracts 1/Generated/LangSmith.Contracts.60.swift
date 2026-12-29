public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceKeys: ServiceKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.APIKeyGetResponse]
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.Create) async throws(LangSmith.Failure) -> LangSmith.APIKeyCreateResponse
            func update(
                apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse
            func delete(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/service-keys"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/service-keys"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/service-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/service-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.workspaceIds = workspaceIds
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var readOnly: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            description: String? = nil,
            readOnly: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.description = description
            self.readOnly = readOnly
            self.expiresAt = expiresAt
            self.workspaces = workspaces
            self.roleId = roleId
            self.orgRoleId = orgRoleId
            self.defaultWorkspaceId = defaultWorkspaceId
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.roleId = roleId
            self.orgRoleId = orgRoleId
        }
    }
}
