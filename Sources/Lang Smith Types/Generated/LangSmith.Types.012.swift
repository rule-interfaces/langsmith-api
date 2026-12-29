public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInfo: Hashable, Sendable, JSON.Coded {
        public var config: LangSmith.OrganizationConfig
        public var isPersonal: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var displayName: String?
        public var avatarUrl: String?
        public var topicSearchEnabled: Bool?
        public var ravenEnabled: Bool?
        public var engineEnabled: Bool?
        public var engineLcuSpendLimitMonthly: String?
        public var tier: LangSmith.OrganizationInfo.Tier?
        public var reachedMaxWorkspaces: Bool?
        public var permissions: [String]?
        public var orgRoleName: LangSmith.OrganizationInfo.OrgRoleName?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var disabled: Bool?
        public var memberDisabled: Bool?
        public var isSsoUser: Bool?
        public var ssoOnly: Bool?
        public var jitProvisioningEnabled: Bool?
        public var invitesEnabled: Bool?
        public var ssoLoginSlug: String?
        public var publicSharingDisabled: Bool?
        public var patCreationDisabled: Bool?
        public var apiKeyCreationFromApiKeysEnabled: Bool?
        public var workspaceAdminCanInviteToOrg: Bool?
        public var byocCreateSaasWorkspaceEnabled: Bool?
        public var marketplacePayoutsEnabled: Bool?
        public var defaultSsoProvision: Bool?
        public var maxApiKeyExpiryDays: Int64?
        public var securityContact: String?
        public var securityContacts: [String]?
        public var maxPatExpiryDays: Int64?
        public var maxServiceKeyExpiryDays: Int64?
        public var maxTracingKeyExpiryDays: Int64?
        public var scimGroupNameSeparator: String?
        public var canExportUsageBackfill: Bool?
        public var canAccessInstanceAdmin: Bool?
        public var canManageSandboxClusters: Bool?
        public var llmAuthProxyEnabled: Bool?
        public var oidcLoginEnabled: Bool?
        public var llmAuthProxyJwtAudience: String?
        public var ipAllowlist: [String]?
        public var ipAllowlistEnabled: Bool?
        public var disabledModelProviders: [String]?
        public var restrictBrowserSecrets: Bool?
        public var gatewayAutoModeApprovalEnabled: Bool?
        public var llmAuthProxyAllowedUrls: [String]?
        public var oidcSsoAvailable: Bool?
        public var managedEvalsEnabled: Bool?
        public var managedEvalTermsAcceptedAt: String?

        @inline(never)
        public init(
            config: LangSmith.OrganizationConfig,
            isPersonal: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            displayName: String? = nil,
            avatarUrl: String? = nil,
            topicSearchEnabled: Bool? = nil,
            ravenEnabled: Bool? = nil,
            engineEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: String? = nil,
            tier: LangSmith.OrganizationInfo.Tier? = nil,
            reachedMaxWorkspaces: Bool? = nil,
            permissions: [String]? = nil,
            orgRoleName: LangSmith.OrganizationInfo.OrgRoleName? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            disabled: Bool? = nil,
            memberDisabled: Bool? = nil,
            isSsoUser: Bool? = nil,
            ssoOnly: Bool? = nil,
            jitProvisioningEnabled: Bool? = nil,
            invitesEnabled: Bool? = nil,
            ssoLoginSlug: String? = nil,
            publicSharingDisabled: Bool? = nil,
            patCreationDisabled: Bool? = nil,
            apiKeyCreationFromApiKeysEnabled: Bool? = nil,
            workspaceAdminCanInviteToOrg: Bool? = nil,
            byocCreateSaasWorkspaceEnabled: Bool? = nil,
            marketplacePayoutsEnabled: Bool? = nil,
            defaultSsoProvision: Bool? = nil,
            maxApiKeyExpiryDays: Int64? = nil,
            securityContact: String? = nil,
            securityContacts: [String]? = nil,
            maxPatExpiryDays: Int64? = nil,
            maxServiceKeyExpiryDays: Int64? = nil,
            maxTracingKeyExpiryDays: Int64? = nil,
            scimGroupNameSeparator: String? = nil,
            canExportUsageBackfill: Bool? = nil,
            canAccessInstanceAdmin: Bool? = nil,
            canManageSandboxClusters: Bool? = nil,
            llmAuthProxyEnabled: Bool? = nil,
            oidcLoginEnabled: Bool? = nil,
            llmAuthProxyJwtAudience: String? = nil,
            ipAllowlist: [String]? = nil,
            ipAllowlistEnabled: Bool? = nil,
            disabledModelProviders: [String]? = nil,
            restrictBrowserSecrets: Bool? = nil,
            gatewayAutoModeApprovalEnabled: Bool? = nil,
            llmAuthProxyAllowedUrls: [String]? = nil,
            oidcSsoAvailable: Bool? = nil,
            managedEvalsEnabled: Bool? = nil,
            managedEvalTermsAcceptedAt: String? = nil
        ) {
            self.config = config
            self.isPersonal = isPersonal
            self.id = id
            self.displayName = displayName
            self.avatarUrl = avatarUrl
            self.topicSearchEnabled = topicSearchEnabled
            self.ravenEnabled = ravenEnabled
            self.engineEnabled = engineEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
            self.tier = tier
            self.reachedMaxWorkspaces = reachedMaxWorkspaces
            self.permissions = permissions
            self.orgRoleName = orgRoleName
            self.orgRoleId = orgRoleId
            self.disabled = disabled
            self.memberDisabled = memberDisabled
            self.isSsoUser = isSsoUser
            self.ssoOnly = ssoOnly
            self.jitProvisioningEnabled = jitProvisioningEnabled
            self.invitesEnabled = invitesEnabled
            self.ssoLoginSlug = ssoLoginSlug
            self.publicSharingDisabled = publicSharingDisabled
            self.patCreationDisabled = patCreationDisabled
            self.apiKeyCreationFromApiKeysEnabled = apiKeyCreationFromApiKeysEnabled
            self.workspaceAdminCanInviteToOrg = workspaceAdminCanInviteToOrg
            self.byocCreateSaasWorkspaceEnabled = byocCreateSaasWorkspaceEnabled
            self.marketplacePayoutsEnabled = marketplacePayoutsEnabled
            self.defaultSsoProvision = defaultSsoProvision
            self.maxApiKeyExpiryDays = maxApiKeyExpiryDays
            self.securityContact = securityContact
            self.securityContacts = securityContacts
            self.maxPatExpiryDays = maxPatExpiryDays
            self.maxServiceKeyExpiryDays = maxServiceKeyExpiryDays
            self.maxTracingKeyExpiryDays = maxTracingKeyExpiryDays
            self.scimGroupNameSeparator = scimGroupNameSeparator
            self.canExportUsageBackfill = canExportUsageBackfill
            self.canAccessInstanceAdmin = canAccessInstanceAdmin
            self.canManageSandboxClusters = canManageSandboxClusters
            self.llmAuthProxyEnabled = llmAuthProxyEnabled
            self.oidcLoginEnabled = oidcLoginEnabled
            self.llmAuthProxyJwtAudience = llmAuthProxyJwtAudience
            self.ipAllowlist = ipAllowlist
            self.ipAllowlistEnabled = ipAllowlistEnabled
            self.disabledModelProviders = disabledModelProviders
            self.restrictBrowserSecrets = restrictBrowserSecrets
            self.gatewayAutoModeApprovalEnabled = gatewayAutoModeApprovalEnabled
            self.llmAuthProxyAllowedUrls = llmAuthProxyAllowedUrls
            self.oidcSsoAvailable = oidcSsoAvailable
            self.managedEvalsEnabled = managedEvalsEnabled
            self.managedEvalTermsAcceptedAt = managedEvalTermsAcceptedAt
        }
    }
}

extension LangSmith.OrganizationInfo.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_plan": .noPlan
            case "developer": .developer
            case "developer_01_2026": .developer012026
            case "developer_07_2026": .developer072026
            case "developer_10_2026": .developer102026
            case "plus": .plus
            case "plus_01_2026": .plus012026
            case "plus_07_2026": .plus072026
            case "plus_10_2026": .plus102026
            case "plus_11_2026": .plus112026
            case "enterprise": .enterprise
            case "developer_legacy": .developerLegacy
            case "plus_legacy": .plusLegacy
            case "free": .free
            case "free_07_2026": .free072026
            case "free_10_2026": .free102026
            case "enterprise_legacy": .enterpriseLegacy
            case "startup": .startup
            case "startup_v0": .startupV0
            case "startup_07_2026": .startup072026
            case "startup_10_2026": .startup102026
            case "partner": .partner
            case "premier": .premier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPlan: "no_plan"
        case .developer: "developer"
        case .developer012026: "developer_01_2026"
        case .developer072026: "developer_07_2026"
        case .developer102026: "developer_10_2026"
        case .plus: "plus"
        case .plus012026: "plus_01_2026"
        case .plus072026: "plus_07_2026"
        case .plus102026: "plus_10_2026"
        case .plus112026: "plus_11_2026"
        case .enterprise: "enterprise"
        case .developerLegacy: "developer_legacy"
        case .plusLegacy: "plus_legacy"
        case .free: "free"
        case .free072026: "free_07_2026"
        case .free102026: "free_10_2026"
        case .enterpriseLegacy: "enterprise_legacy"
        case .startup: "startup"
        case .startupV0: "startup_v0"
        case .startup072026: "startup_07_2026"
        case .startup102026: "startup_10_2026"
        case .partner: "partner"
        case .premier: "premier"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrganizationInfo.OrgRoleName {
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

extension LangSmith.OrganizationInfo {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPlan
        case developer
        case developer012026
        case developer072026
        case developer102026
        case plus
        case plus012026
        case plus072026
        case plus102026
        case plus112026
        case enterprise
        case developerLegacy
        case plusLegacy
        case free
        case free072026
        case free102026
        case enterpriseLegacy
        case startup
        case startupV0
        case startup072026
        case startup102026
        case partner
        case premier
        case other(String)
    }
}

extension LangSmith.OrganizationInfo {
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
