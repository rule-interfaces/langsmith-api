public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgMemberIdentity: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var readOnly: Bool
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var accessScope: LangSmith.OrgMemberIdentity.AccessScope?
        public var email: String?
        public var fullName: String?
        public var avatarUrl: String?
        public var linkedLoginMethods: [LangSmith.ProviderUserSlim]?
        public var displayName: String?
        public var isDisabled: Bool?
        public var orgIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleName: String?
        public var provisioningMethod: LangSmith.OrgMemberIdentity.ProvisioningMethod?
        public var tenantIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            readOnly: Bool,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            accessScope: LangSmith.OrgMemberIdentity.AccessScope? = nil,
            email: String? = nil,
            fullName: String? = nil,
            avatarUrl: String? = nil,
            linkedLoginMethods: [LangSmith.ProviderUserSlim]? = nil,
            displayName: String? = nil,
            isDisabled: Bool? = nil,
            orgIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleName: String? = nil,
            provisioningMethod: LangSmith.OrgMemberIdentity.ProvisioningMethod? = nil,
            tenantIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.createdAt = createdAt
            self.userId = userId
            self.lsUserId = lsUserId
            self.readOnly = readOnly
            self.tenantId = tenantId
            self.roleId = roleId
            self.roleName = roleName
            self.accessScope = accessScope
            self.email = email
            self.fullName = fullName
            self.avatarUrl = avatarUrl
            self.linkedLoginMethods = linkedLoginMethods
            self.displayName = displayName
            self.isDisabled = isDisabled
            self.orgIdentityId = orgIdentityId
            self.orgRoleId = orgRoleId
            self.orgRoleName = orgRoleName
            self.provisioningMethod = provisioningMethod
            self.tenantIds = tenantIds
        }
    }
}

extension LangSmith.OrgMemberIdentity.AccessScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrgMemberIdentity.ProvisioningMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scim": .scim
            case "saml:jit": .samlJit
            case "oidc:jit": .oidcJit
            case "sso_groups": .ssoGroups
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scim: "scim"
        case .samlJit: "saml:jit"
        case .oidcJit: "oidc:jit"
        case .ssoGroups: "sso_groups"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrgMemberIdentity {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}

extension LangSmith.OrgMemberIdentity {
    public enum ProvisioningMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case samlJit
        case oidcJit
        case ssoGroups
        case other(String)
    }
}
