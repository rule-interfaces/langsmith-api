public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsOrgMemberEnriched: Hashable, Sendable, JSON.Coded {
        public var avatarUrl: String?
        public var createdAt: String?
        public var displayName: String?
        public var email: String?
        public var id: String?
        public var isDisabled: Bool?
        public var isPending: Bool?
        public var linkedLoginMethods: [LangSmith.OrgsLinkedLoginMethod]?
        public var lsUserId: String?
        public var provisioningMethod: LangSmith.OrgsOrgMemberEnriched.ProvisioningMethod?
        public var roleId: String?
        public var roleName: String?
        public var scimGroups: [LangSmith.OrgsSCIMGroup]?
        public var workspaceMemberships: [LangSmith.OrgsWorkspaceMembership]?

        public init(
            avatarUrl: String? = nil,
            createdAt: String? = nil,
            displayName: String? = nil,
            email: String? = nil,
            id: String? = nil,
            isDisabled: Bool? = nil,
            isPending: Bool? = nil,
            linkedLoginMethods: [LangSmith.OrgsLinkedLoginMethod]? = nil,
            lsUserId: String? = nil,
            provisioningMethod: LangSmith.OrgsOrgMemberEnriched.ProvisioningMethod? = nil,
            roleId: String? = nil,
            roleName: String? = nil,
            scimGroups: [LangSmith.OrgsSCIMGroup]? = nil,
            workspaceMemberships: [LangSmith.OrgsWorkspaceMembership]? = nil
        ) {
            self.avatarUrl = avatarUrl
            self.createdAt = createdAt
            self.displayName = displayName
            self.email = email
            self.id = id
            self.isDisabled = isDisabled
            self.isPending = isPending
            self.linkedLoginMethods = linkedLoginMethods
            self.lsUserId = lsUserId
            self.provisioningMethod = provisioningMethod
            self.roleId = roleId
            self.roleName = roleName
            self.scimGroups = scimGroups
            self.workspaceMemberships = workspaceMemberships
        }
    }
}

extension LangSmith.OrgsOrgMemberEnriched.ProvisioningMethod {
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

extension LangSmith.OrgsOrgMemberEnriched {
    public enum ProvisioningMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case samlJit
        case oidcJit
        case ssoGroups
        case other(String)
    }
}
