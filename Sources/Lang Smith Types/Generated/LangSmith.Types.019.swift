public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOProvider: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var providerType: LangSmith.SSOProvider.ProviderType?
        public var defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadataUrl: String?
        public var metadataXml: String?
        public var oidcIssuerUrl: String?
        public var oidcClientId: String?
        public var oidcScopes: [String]?
        public var oidcClaimMapping: [String: String]?
        public var ssoGroupsEnabled: Bool?
        public var ssoGroupsClaimField: String?
        public var ssoGroupsRequired: Bool?
        public var ssoGroupsRoleSyncEnabled: Bool?
        public var attributeMapping: LangSmith.SupabaseAttributeMapping?
        public var attributeMappingLoadError: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            providerType: LangSmith.SSOProvider.ProviderType? = nil,
            defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadataUrl: String? = nil,
            metadataXml: String? = nil,
            oidcIssuerUrl: String? = nil,
            oidcClientId: String? = nil,
            oidcScopes: [String]? = nil,
            oidcClaimMapping: [String: String]? = nil,
            ssoGroupsEnabled: Bool? = nil,
            ssoGroupsClaimField: String? = nil,
            ssoGroupsRequired: Bool? = nil,
            ssoGroupsRoleSyncEnabled: Bool? = nil,
            attributeMapping: LangSmith.SupabaseAttributeMapping? = nil,
            attributeMappingLoadError: String? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.providerId = providerId
            self.defaultWorkspaceRoleId = defaultWorkspaceRoleId
            self.defaultWorkspaceIds = defaultWorkspaceIds
            self.providerType = providerType
            self.defaultOrganizationRoleId = defaultOrganizationRoleId
            self.metadataUrl = metadataUrl
            self.metadataXml = metadataXml
            self.oidcIssuerUrl = oidcIssuerUrl
            self.oidcClientId = oidcClientId
            self.oidcScopes = oidcScopes
            self.oidcClaimMapping = oidcClaimMapping
            self.ssoGroupsEnabled = ssoGroupsEnabled
            self.ssoGroupsClaimField = ssoGroupsClaimField
            self.ssoGroupsRequired = ssoGroupsRequired
            self.ssoGroupsRoleSyncEnabled = ssoGroupsRoleSyncEnabled
            self.attributeMapping = attributeMapping
            self.attributeMappingLoadError = attributeMappingLoadError
        }
    }
}

extension LangSmith.SSOProvider.ProviderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml": .saml
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saml: "saml"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension LangSmith.SSOProvider {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}
