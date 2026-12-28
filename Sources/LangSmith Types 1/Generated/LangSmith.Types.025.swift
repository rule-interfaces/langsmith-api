public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationListItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var displayName: String
        public var isPersonal: Bool
        public var disabled: Bool
        public var avatarUrl: String?
        public var tier: LangSmith.OrganizationListItem.Tier?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ssoLoginSlug: String?
        public var ssoOnly: Bool?
        public var jitProvisioningEnabled: Bool?
        public var invitesEnabled: Bool?
        public var publicSharingDisabled: Bool?
        public var patCreationDisabled: Bool?
        public var apiKeyCreationFromApiKeysEnabled: Bool?
        public var workspaceAdminCanInviteToOrg: Bool?
        public var byocCreateSaasWorkspaceEnabled: Bool?
        public var defaultSsoProvision: Bool?
        public var maxApiKeyExpiryDays: Int64?
        public var securityContact: String?
        public var securityContacts: [String]?
        public var maxPatExpiryDays: Int64?
        public var maxServiceKeyExpiryDays: Int64?
        public var maxTracingKeyExpiryDays: Int64?
        public var scimGroupNameSeparator: String?
        public var llmAuthProxyEnabled: Bool?
        public var oidcLoginEnabled: Bool?
        public var llmAuthProxyJwtAudience: String?
        public var ipAllowlist: [String]?
        public var disabledModelProviders: [String]?
        public var restrictBrowserSecrets: Bool?
        public var gatewayAutoModeApprovalEnabled: Bool?
        public var llmAuthProxyAllowedUrls: [String]?
        public var topicSearchEnabled: Bool?
        public var ravenEnabled: Bool?
        public var engineEnabled: Bool?
        public var engineLcuSpendLimitMonthly: String?
        public var managedEvalsEnabled: Bool?
        public var needsSignIn: Bool?
        public var signInMethod: LangSmith.OrganizationListItem.SignInMethod?
        public var ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            displayName: String,
            isPersonal: Bool,
            disabled: Bool,
            avatarUrl: String? = nil,
            tier: LangSmith.OrganizationListItem.Tier? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ssoLoginSlug: String? = nil,
            ssoOnly: Bool? = nil,
            jitProvisioningEnabled: Bool? = nil,
            invitesEnabled: Bool? = nil,
            publicSharingDisabled: Bool? = nil,
            patCreationDisabled: Bool? = nil,
            apiKeyCreationFromApiKeysEnabled: Bool? = nil,
            workspaceAdminCanInviteToOrg: Bool? = nil,
            byocCreateSaasWorkspaceEnabled: Bool? = nil,
            defaultSsoProvision: Bool? = nil,
            maxApiKeyExpiryDays: Int64? = nil,
            securityContact: String? = nil,
            securityContacts: [String]? = nil,
            maxPatExpiryDays: Int64? = nil,
            maxServiceKeyExpiryDays: Int64? = nil,
            maxTracingKeyExpiryDays: Int64? = nil,
            scimGroupNameSeparator: String? = nil,
            llmAuthProxyEnabled: Bool? = nil,
            oidcLoginEnabled: Bool? = nil,
            llmAuthProxyJwtAudience: String? = nil,
            ipAllowlist: [String]? = nil,
            disabledModelProviders: [String]? = nil,
            restrictBrowserSecrets: Bool? = nil,
            gatewayAutoModeApprovalEnabled: Bool? = nil,
            llmAuthProxyAllowedUrls: [String]? = nil,
            topicSearchEnabled: Bool? = nil,
            ravenEnabled: Bool? = nil,
            engineEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: String? = nil,
            managedEvalsEnabled: Bool? = nil,
            needsSignIn: Bool? = nil,
            signInMethod: LangSmith.OrganizationListItem.SignInMethod? = nil,
            ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.id = id
            self.displayName = displayName
            self.isPersonal = isPersonal
            self.disabled = disabled
            self.avatarUrl = avatarUrl
            self.tier = tier
            self.createdAt = createdAt
            self.createdByUserId = createdByUserId
            self.createdByLsUserId = createdByLsUserId
            self.modifiedAt = modifiedAt
            self.ssoLoginSlug = ssoLoginSlug
            self.ssoOnly = ssoOnly
            self.jitProvisioningEnabled = jitProvisioningEnabled
            self.invitesEnabled = invitesEnabled
            self.publicSharingDisabled = publicSharingDisabled
            self.patCreationDisabled = patCreationDisabled
            self.apiKeyCreationFromApiKeysEnabled = apiKeyCreationFromApiKeysEnabled
            self.workspaceAdminCanInviteToOrg = workspaceAdminCanInviteToOrg
            self.byocCreateSaasWorkspaceEnabled = byocCreateSaasWorkspaceEnabled
            self.defaultSsoProvision = defaultSsoProvision
            self.maxApiKeyExpiryDays = maxApiKeyExpiryDays
            self.securityContact = securityContact
            self.securityContacts = securityContacts
            self.maxPatExpiryDays = maxPatExpiryDays
            self.maxServiceKeyExpiryDays = maxServiceKeyExpiryDays
            self.maxTracingKeyExpiryDays = maxTracingKeyExpiryDays
            self.scimGroupNameSeparator = scimGroupNameSeparator
            self.llmAuthProxyEnabled = llmAuthProxyEnabled
            self.oidcLoginEnabled = oidcLoginEnabled
            self.llmAuthProxyJwtAudience = llmAuthProxyJwtAudience
            self.ipAllowlist = ipAllowlist
            self.disabledModelProviders = disabledModelProviders
            self.restrictBrowserSecrets = restrictBrowserSecrets
            self.gatewayAutoModeApprovalEnabled = gatewayAutoModeApprovalEnabled
            self.llmAuthProxyAllowedUrls = llmAuthProxyAllowedUrls
            self.topicSearchEnabled = topicSearchEnabled
            self.ravenEnabled = ravenEnabled
            self.engineEnabled = engineEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
            self.managedEvalsEnabled = managedEvalsEnabled
            self.needsSignIn = needsSignIn
            self.signInMethod = signInMethod
            self.ssoProviderId = ssoProviderId
        }
    }
}

extension LangSmith.OrganizationListItem.Tier {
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

extension LangSmith.OrganizationListItem.SignInMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sso": .sso
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sso: "sso"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrganizationListItem {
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

extension LangSmith.OrganizationListItem {
    public enum SignInMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sso
        case standard
        case other(String)
    }
}
