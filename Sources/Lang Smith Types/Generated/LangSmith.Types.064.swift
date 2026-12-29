public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsOrganizationInfo: Hashable, Sendable, JSON.Coded {
        public var apiKeyCreationFromApiKeysEnabled: Bool?
        public var avatarUrl: String?
        public var byocCreateSaasWorkspaceEnabled: Bool?
        public var canAccessInstanceAdmin: Bool?
        public var canExportUsageBackfill: Bool?
        public var canManageSandboxClusters: Bool?
        public var config: LangSmith.AuthnOrganizationConfig?
        public var defaultSsoProvision: Bool?
        public var disabled: Bool?
        public var disabledModelProviders: [String]?
        public var displayName: String?
        public var engineEnabled: Bool?
        public var engineLcuSpendLimitMonthly: String?
        public var gatewayAutoModeApprovalEnabled: Bool?
        public var id: String?
        public var invitesEnabled: Bool?
        public var ipAllowlist: [String]?
        public var ipAllowlistEnabled: Bool?
        public var isPersonal: Bool?
        public var isSsoUser: Bool?
        public var jitProvisioningEnabled: Bool?
        public var llmAuthProxyAllowedUrls: [String]?
        public var llmAuthProxyEnabled: Bool?
        public var llmAuthProxyJwtAudience: String?
        public var managedEvalTermsAcceptedAt: String?
        public var managedEvalsEnabled: Bool?
        public var marketplacePayoutsEnabled: Bool?
        public var maxApiKeyExpiryDays: Int64?
        public var maxPatExpiryDays: Int64?
        public var maxServiceKeyExpiryDays: Int64?
        public var maxTracingKeyExpiryDays: Int64?
        public var memberDisabled: Bool?
        public var oidcLoginEnabled: Bool?
        public var oidcSsoAvailable: Bool?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleName: LangSmith.OrgsOrganizationInfo.OrgRoleName?
        public var patCreationDisabled: Bool?
        public var permissions: [String]?
        public var publicSharingDisabled: Bool?
        public var ravenEnabled: Bool?
        public var reachedMaxWorkspaces: Bool?
        public var restrictBrowserSecrets: Bool?
        public var scimGroupNameSeparator: String?
        public var securityContact: String?
        public var securityContacts: [String]?
        public var ssoLoginSlug: String?
        public var ssoOnly: Bool?
        public var tier: String?
        public var topicSearchEnabled: Bool?
        public var workspaceAdminCanInviteToOrg: Bool?

        @inline(never)
        public init(
            apiKeyCreationFromApiKeysEnabled: Bool? = nil,
            avatarUrl: String? = nil,
            byocCreateSaasWorkspaceEnabled: Bool? = nil,
            canAccessInstanceAdmin: Bool? = nil,
            canExportUsageBackfill: Bool? = nil,
            canManageSandboxClusters: Bool? = nil,
            config: LangSmith.AuthnOrganizationConfig? = nil,
            defaultSsoProvision: Bool? = nil,
            disabled: Bool? = nil,
            disabledModelProviders: [String]? = nil,
            displayName: String? = nil,
            engineEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: String? = nil,
            gatewayAutoModeApprovalEnabled: Bool? = nil,
            id: String? = nil,
            invitesEnabled: Bool? = nil,
            ipAllowlist: [String]? = nil,
            ipAllowlistEnabled: Bool? = nil,
            isPersonal: Bool? = nil,
            isSsoUser: Bool? = nil,
            jitProvisioningEnabled: Bool? = nil,
            llmAuthProxyAllowedUrls: [String]? = nil,
            llmAuthProxyEnabled: Bool? = nil,
            llmAuthProxyJwtAudience: String? = nil,
            managedEvalTermsAcceptedAt: String? = nil,
            managedEvalsEnabled: Bool? = nil,
            marketplacePayoutsEnabled: Bool? = nil,
            maxApiKeyExpiryDays: Int64? = nil,
            maxPatExpiryDays: Int64? = nil,
            maxServiceKeyExpiryDays: Int64? = nil,
            maxTracingKeyExpiryDays: Int64? = nil,
            memberDisabled: Bool? = nil,
            oidcLoginEnabled: Bool? = nil,
            oidcSsoAvailable: Bool? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleName: LangSmith.OrgsOrganizationInfo.OrgRoleName? = nil,
            patCreationDisabled: Bool? = nil,
            permissions: [String]? = nil,
            publicSharingDisabled: Bool? = nil,
            ravenEnabled: Bool? = nil,
            reachedMaxWorkspaces: Bool? = nil,
            restrictBrowserSecrets: Bool? = nil,
            scimGroupNameSeparator: String? = nil,
            securityContact: String? = nil,
            securityContacts: [String]? = nil,
            ssoLoginSlug: String? = nil,
            ssoOnly: Bool? = nil,
            tier: String? = nil,
            topicSearchEnabled: Bool? = nil,
            workspaceAdminCanInviteToOrg: Bool? = nil
        ) {
            self.apiKeyCreationFromApiKeysEnabled = apiKeyCreationFromApiKeysEnabled
            self.avatarUrl = avatarUrl
            self.byocCreateSaasWorkspaceEnabled = byocCreateSaasWorkspaceEnabled
            self.canAccessInstanceAdmin = canAccessInstanceAdmin
            self.canExportUsageBackfill = canExportUsageBackfill
            self.canManageSandboxClusters = canManageSandboxClusters
            self.config = config
            self.defaultSsoProvision = defaultSsoProvision
            self.disabled = disabled
            self.disabledModelProviders = disabledModelProviders
            self.displayName = displayName
            self.engineEnabled = engineEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
            self.gatewayAutoModeApprovalEnabled = gatewayAutoModeApprovalEnabled
            self.id = id
            self.invitesEnabled = invitesEnabled
            self.ipAllowlist = ipAllowlist
            self.ipAllowlistEnabled = ipAllowlistEnabled
            self.isPersonal = isPersonal
            self.isSsoUser = isSsoUser
            self.jitProvisioningEnabled = jitProvisioningEnabled
            self.llmAuthProxyAllowedUrls = llmAuthProxyAllowedUrls
            self.llmAuthProxyEnabled = llmAuthProxyEnabled
            self.llmAuthProxyJwtAudience = llmAuthProxyJwtAudience
            self.managedEvalTermsAcceptedAt = managedEvalTermsAcceptedAt
            self.managedEvalsEnabled = managedEvalsEnabled
            self.marketplacePayoutsEnabled = marketplacePayoutsEnabled
            self.maxApiKeyExpiryDays = maxApiKeyExpiryDays
            self.maxPatExpiryDays = maxPatExpiryDays
            self.maxServiceKeyExpiryDays = maxServiceKeyExpiryDays
            self.maxTracingKeyExpiryDays = maxTracingKeyExpiryDays
            self.memberDisabled = memberDisabled
            self.oidcLoginEnabled = oidcLoginEnabled
            self.oidcSsoAvailable = oidcSsoAvailable
            self.orgRoleId = orgRoleId
            self.orgRoleName = orgRoleName
            self.patCreationDisabled = patCreationDisabled
            self.permissions = permissions
            self.publicSharingDisabled = publicSharingDisabled
            self.ravenEnabled = ravenEnabled
            self.reachedMaxWorkspaces = reachedMaxWorkspaces
            self.restrictBrowserSecrets = restrictBrowserSecrets
            self.scimGroupNameSeparator = scimGroupNameSeparator
            self.securityContact = securityContact
            self.securityContacts = securityContacts
            self.ssoLoginSlug = ssoLoginSlug
            self.ssoOnly = ssoOnly
            self.tier = tier
            self.topicSearchEnabled = topicSearchEnabled
            self.workspaceAdminCanInviteToOrg = workspaceAdminCanInviteToOrg
        }
    }
}

extension LangSmith.OrgsOrganizationInfo.OrgRoleName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORGANIZATION_ADMIN": .organizationAdmin
            case "ORGANIZATION_OPERATOR": .organizationOperator
            case "ORGANIZATION_USER": .organizationUser
            case "ORGANIZATION_VIEWER": .organizationViewer
            case "ORGANIZATION_RESTRICTED": .organizationRestricted
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organizationAdmin: "ORGANIZATION_ADMIN"
        case .organizationOperator: "ORGANIZATION_OPERATOR"
        case .organizationUser: "ORGANIZATION_USER"
        case .organizationViewer: "ORGANIZATION_VIEWER"
        case .organizationRestricted: "ORGANIZATION_RESTRICTED"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrgsOrganizationInfo {
    public enum OrgRoleName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organizationAdmin
        case organizationOperator
        case organizationUser
        case organizationViewer
        case organizationRestricted
        case custom
        case other(String)
    }
}
