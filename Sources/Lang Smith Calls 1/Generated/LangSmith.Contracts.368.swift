public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct Workspace: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public func workspace(_ workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Workspace {
        .init(contract: contract, userGroupId: userGroupId, workspaceId: workspaceId)
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Workspace {
    public func get() async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupWorkspaceGrant {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.get(userGroupId: self.userGroupId, workspaceId: self.workspaceId)
    }

    public func update(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupWorkspaceGrant {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.update(
            userGroupId: self.userGroupId,
            workspaceId: self.workspaceId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Update(roleId: roleId)
        )
    }

    public func delete() async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.delete(userGroupId: self.userGroupId, workspaceId: self.workspaceId)
    }
}
