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
    public struct WorkspaceInviteResult: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceRoleName: String?
        public var password: String?
        public var fullName: String?
        public var accessScope: LangSmith.WorkspaceInviteResult.AccessScope?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleName: String?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            email: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceRoleName: String? = nil,
            password: String? = nil,
            fullName: String? = nil,
            accessScope: LangSmith.WorkspaceInviteResult.AccessScope? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleName: String? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.email = email
            self.id = id
            self.createdAt = createdAt
            self.readOnly = readOnly
            self.roleId = roleId
            self.roleName = roleName
            self.workspaceIds = workspaceIds
            self.workspaceRoleId = workspaceRoleId
            self.workspaceRoleName = workspaceRoleName
            self.password = password
            self.fullName = fullName
            self.accessScope = accessScope
            self.userId = userId
            self.tenantId = tenantId
            self.organizationId = organizationId
            self.orgRoleId = orgRoleId
            self.orgRoleName = orgRoleName
            self.lsUserId = lsUserId
        }
    }
}

extension LangSmith.WorkspaceInviteResult.AccessScope {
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

extension LangSmith.WorkspaceInviteResult {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
