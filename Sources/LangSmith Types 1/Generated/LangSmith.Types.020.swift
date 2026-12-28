public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderUserSlim: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var provider: LangSmith.ProviderUserSlim.Provider?
        public var samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var providerUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: String?
        public var fullName: String?
        public var firstName: String?
        public var lastName: String?
        public var username: String?
        public var isDisabled: Bool?
        public var provisioningMethod: LangSmith.ProviderUserSlim.ProvisioningMethod?
        public var emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            provider: LangSmith.ProviderUserSlim.Provider? = nil,
            samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            providerUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            email: String? = nil,
            fullName: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            username: String? = nil,
            isDisabled: Bool? = nil,
            provisioningMethod: LangSmith.ProviderUserSlim.ProvisioningMethod? = nil,
            emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.lsUserId = lsUserId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.provider = provider
            self.samlProviderId = samlProviderId
            self.providerUserId = providerUserId
            self.email = email
            self.fullName = fullName
            self.firstName = firstName
            self.lastName = lastName
            self.username = username
            self.isDisabled = isDisabled
            self.provisioningMethod = provisioningMethod
            self.emailConfirmedAt = emailConfirmedAt
        }
    }
}

extension LangSmith.ProviderUserSlim.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "supabase:non-sso": .supabaseNonSso
            case "supabase:sso": .supabaseSso
            case "oidc": .oidc
            case "custom-oidc": .customOidc
            case "oidc-sso": .oidcSso
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .supabaseNonSso: "supabase:non-sso"
        case .supabaseSso: "supabase:sso"
        case .oidc: "oidc"
        case .customOidc: "custom-oidc"
        case .oidcSso: "oidc-sso"
        case .other(let value): value
        }
    }
}

extension LangSmith.ProviderUserSlim.ProvisioningMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scim": .scim
            case "saml:jit": .samlJit
            case "bootstrap": .bootstrap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scim: "scim"
        case .samlJit: "saml:jit"
        case .bootstrap: "bootstrap"
        case .other(let value): value
        }
    }
}

extension LangSmith.ProviderUserSlim {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case supabaseNonSso
        case supabaseSso
        case oidc
        case customOidc
        case oidcSso
        case other(String)
    }
}

extension LangSmith.ProviderUserSlim {
    public enum ProvisioningMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case samlJit
        case bootstrap
        case other(String)
    }
}
