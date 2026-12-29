public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsUserGroupListItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var description: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var idpSyncEnabled: Bool
        public var name: String
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: String
        public var idpGroupName: String?
        public var parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: String,
            description: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            idpSyncEnabled: Bool,
            name: String,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: String,
            idpGroupName: String? = nil,
            parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.idpSyncEnabled = idpSyncEnabled
            self.name = name
            self.organizationId = organizationId
            self.updatedAt = updatedAt
            self.idpGroupName = idpGroupName
            self.parentUserGroupId = parentUserGroupId
            self.roleId = roleId
            self.roleName = roleName
            self.workspaceId = workspaceId
        }
    }
}
