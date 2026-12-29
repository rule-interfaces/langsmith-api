public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsUserGroupWorkspaceGrant: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var roleName: String
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(createdAt: String, roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, roleName: String, updatedAt: String, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.createdAt = createdAt
            self.roleId = roleId
            self.roleName = roleName
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
        }
    }
}
