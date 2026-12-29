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

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SsoSettings: SsoSettings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.SSOProvider]
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Create) async throws(LangSmith.Failure) -> LangSmith.SSOProvider
            func update(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Update) async throws(LangSmith.Failure) -> LangSmith.SSOProvider
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.SSOProvider
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/sso-settings"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/sso-settings"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/sso-settings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/sso-settings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadataXml: String?
        public var metadataUrl: String?
        public var attributeMapping: LangSmith.SupabaseAttributeMapping?
        public var ssoGroupsEnabled: Bool?
        public var ssoGroupsClaimField: String?
        public var ssoGroupsRequired: Bool?
        public var ssoGroupsRoleSyncEnabled: Bool?

        public init(
            defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadataXml: String? = nil,
            metadataUrl: String? = nil,
            attributeMapping: LangSmith.SupabaseAttributeMapping? = nil,
            ssoGroupsEnabled: Bool? = nil,
            ssoGroupsClaimField: String? = nil,
            ssoGroupsRequired: Bool? = nil,
            ssoGroupsRoleSyncEnabled: Bool? = nil
        ) {
            self.defaultWorkspaceRoleId = defaultWorkspaceRoleId
            self.defaultWorkspaceIds = defaultWorkspaceIds
            self.defaultOrganizationRoleId = defaultOrganizationRoleId
            self.metadataXml = metadataXml
            self.metadataUrl = metadataUrl
            self.attributeMapping = attributeMapping
            self.ssoGroupsEnabled = ssoGroupsEnabled
            self.ssoGroupsClaimField = ssoGroupsClaimField
            self.ssoGroupsRequired = ssoGroupsRequired
            self.ssoGroupsRoleSyncEnabled = ssoGroupsRoleSyncEnabled
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadataUrl: String?
        public var metadataXml: String?
        public var ssoGroupsEnabled: Bool?
        public var ssoGroupsClaimField: String?
        public var ssoGroupsRequired: Bool?
        public var ssoGroupsRoleSyncEnabled: Bool?
        public var attributeMapping: LangSmith.SupabaseAttributeMapping?

        public init(
            defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadataUrl: String? = nil,
            metadataXml: String? = nil,
            ssoGroupsEnabled: Bool? = nil,
            ssoGroupsClaimField: String? = nil,
            ssoGroupsRequired: Bool? = nil,
            ssoGroupsRoleSyncEnabled: Bool? = nil,
            attributeMapping: LangSmith.SupabaseAttributeMapping? = nil
        ) {
            self.defaultWorkspaceRoleId = defaultWorkspaceRoleId
            self.defaultWorkspaceIds = defaultWorkspaceIds
            self.defaultOrganizationRoleId = defaultOrganizationRoleId
            self.metadataUrl = metadataUrl
            self.metadataXml = metadataXml
            self.ssoGroupsEnabled = ssoGroupsEnabled
            self.ssoGroupsClaimField = ssoGroupsClaimField
            self.ssoGroupsRequired = ssoGroupsRequired
            self.ssoGroupsRoleSyncEnabled = ssoGroupsRoleSyncEnabled
            self.attributeMapping = attributeMapping
        }
    }
}
