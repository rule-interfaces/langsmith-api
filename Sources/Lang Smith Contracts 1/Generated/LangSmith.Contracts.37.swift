public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationInfo
            func update(_ request: LangSmithContracts1.V1.Orgs.Current.Info.Request.Update) async throws(LangSmith.Failure) -> LangSmith.OrganizationInfo
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Info: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/info"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Info.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/info"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Info.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Info {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Info.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var publicSharingDisabled: Bool?
        public var patCreationDisabled: Bool?
        public var apiKeyCreationFromApiKeysEnabled: Bool?
        public var unshareAll: Bool?
        public var jitProvisioningEnabled: Bool?
        public var workspaceAdminCanInviteToOrg: Bool?
        public var invitesEnabled: Bool?
        public var maxApiKeyExpiryDays: Int64?
        public var securityContact: Coder::Coder.Text<Email::Email.Address>?
        public var securityContacts: [Coder::Coder.Text<Email::Email.Address>]?
        public var maxPatExpiryDays: Int64?
        public var maxServiceKeyExpiryDays: Int64?
        public var maxTracingKeyExpiryDays: Int64?
        public var scimGroupNameSeparator: String?
        public var llmAuthProxyEnabled: Bool?
        public var llmAuthProxyJwtAudience: String?
        public var ipAllowlist: [String]?
        public var disabledModelProviders: [String]?
        public var restrictBrowserSecrets: Bool?
        public var gatewayAutoModeApprovalEnabled: Bool?
        public var byocCreateSaasWorkspaceEnabled: Bool?
        public var llmAuthProxyAllowedUrls: [String]?
        public var topicSearchEnabled: Bool?
        public var ravenEnabled: Bool?
        public var engineEnabled: Bool?
        public var engineLcuSpendLimitMonthly: LangSmithContracts1.V1.Orgs.Current.Info.Request.Update.EngineLcuSpendLimitMonthly?

        public init(
            displayName: String? = nil,
            publicSharingDisabled: Bool? = nil,
            patCreationDisabled: Bool? = nil,
            apiKeyCreationFromApiKeysEnabled: Bool? = nil,
            unshareAll: Bool? = nil,
            jitProvisioningEnabled: Bool? = nil,
            workspaceAdminCanInviteToOrg: Bool? = nil,
            invitesEnabled: Bool? = nil,
            maxApiKeyExpiryDays: Int64? = nil,
            securityContact: Coder::Coder.Text<Email::Email.Address>? = nil,
            securityContacts: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            maxPatExpiryDays: Int64? = nil,
            maxServiceKeyExpiryDays: Int64? = nil,
            maxTracingKeyExpiryDays: Int64? = nil,
            scimGroupNameSeparator: String? = nil,
            llmAuthProxyEnabled: Bool? = nil,
            llmAuthProxyJwtAudience: String? = nil,
            ipAllowlist: [String]? = nil,
            disabledModelProviders: [String]? = nil,
            restrictBrowserSecrets: Bool? = nil,
            gatewayAutoModeApprovalEnabled: Bool? = nil,
            byocCreateSaasWorkspaceEnabled: Bool? = nil,
            llmAuthProxyAllowedUrls: [String]? = nil,
            topicSearchEnabled: Bool? = nil,
            ravenEnabled: Bool? = nil,
            engineEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: LangSmithContracts1.V1.Orgs.Current.Info.Request.Update.EngineLcuSpendLimitMonthly? = nil
        ) {
            self.displayName = displayName
            self.publicSharingDisabled = publicSharingDisabled
            self.patCreationDisabled = patCreationDisabled
            self.apiKeyCreationFromApiKeysEnabled = apiKeyCreationFromApiKeysEnabled
            self.unshareAll = unshareAll
            self.jitProvisioningEnabled = jitProvisioningEnabled
            self.workspaceAdminCanInviteToOrg = workspaceAdminCanInviteToOrg
            self.invitesEnabled = invitesEnabled
            self.maxApiKeyExpiryDays = maxApiKeyExpiryDays
            self.securityContact = securityContact
            self.securityContacts = securityContacts
            self.maxPatExpiryDays = maxPatExpiryDays
            self.maxServiceKeyExpiryDays = maxServiceKeyExpiryDays
            self.maxTracingKeyExpiryDays = maxTracingKeyExpiryDays
            self.scimGroupNameSeparator = scimGroupNameSeparator
            self.llmAuthProxyEnabled = llmAuthProxyEnabled
            self.llmAuthProxyJwtAudience = llmAuthProxyJwtAudience
            self.ipAllowlist = ipAllowlist
            self.disabledModelProviders = disabledModelProviders
            self.restrictBrowserSecrets = restrictBrowserSecrets
            self.gatewayAutoModeApprovalEnabled = gatewayAutoModeApprovalEnabled
            self.byocCreateSaasWorkspaceEnabled = byocCreateSaasWorkspaceEnabled
            self.llmAuthProxyAllowedUrls = llmAuthProxyAllowedUrls
            self.topicSearchEnabled = topicSearchEnabled
            self.ravenEnabled = ravenEnabled
            self.engineEnabled = engineEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Info.Request.Update.EngineLcuSpendLimitMonthly {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Info.Request.Update {
    public enum EngineLcuSpendLimitMonthly: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
