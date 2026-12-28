public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogSSOProvisioning: Hashable, Sendable, JSON.Coded {
        public var method: LangSmith.AuditLogSSOProvisioning.Method
        public var organizationRoleId: String?
        public var workspaceRoleId: String?
        public var workspaceIds: [String]?

        public init(method: LangSmith.AuditLogSSOProvisioning.Method, organizationRoleId: String? = nil, workspaceRoleId: String? = nil, workspaceIds: [String]? = nil) {
            self.method = method
            self.organizationRoleId = organizationRoleId
            self.workspaceRoleId = workspaceRoleId
            self.workspaceIds = workspaceIds
        }
    }
}

extension LangSmith.AuditLogSSOProvisioning.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml": .saml
            case "oidc": .oidc
            case "self_hosted_oidc": .selfHostedOidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saml: "saml"
        case .oidc: "oidc"
        case .selfHostedOidc: "self_hosted_oidc"
        case .other(let value): value
        }
    }
}

extension LangSmith.AuditLogSSOProvisioning {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case selfHostedOidc
        case other(String)
    }
}
