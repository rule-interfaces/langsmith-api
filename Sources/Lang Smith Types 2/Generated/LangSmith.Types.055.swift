public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOProviderSlim: Hashable, Sendable, JSON.Coded {
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationDisplayName: String
        public var ssoLoginSlug: String
        public var providerType: LangSmith.SSOProviderSlim.ProviderType?

        public init(
            providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationDisplayName: String,
            ssoLoginSlug: String,
            providerType: LangSmith.SSOProviderSlim.ProviderType? = nil
        ) {
            self.providerId = providerId
            self.organizationId = organizationId
            self.organizationDisplayName = organizationDisplayName
            self.ssoLoginSlug = ssoLoginSlug
            self.providerType = providerType
        }
    }
}

extension LangSmith.SSOProviderSlim.ProviderType {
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

extension LangSmith.SSOProviderSlim {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}
