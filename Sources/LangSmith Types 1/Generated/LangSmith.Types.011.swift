public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingIdentityCreate: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceRoleName: String?
        public var password: String?
        public var fullName: String?

        public init(
            email: String,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceRoleName: String? = nil,
            password: String? = nil,
            fullName: String? = nil
        ) {
            self.email = email
            self.readOnly = readOnly
            self.roleId = roleId
            self.roleName = roleName
            self.workspaceIds = workspaceIds
            self.workspaceRoleId = workspaceRoleId
            self.workspaceRoleName = workspaceRoleName
            self.password = password
            self.fullName = fullName
        }
    }
}
