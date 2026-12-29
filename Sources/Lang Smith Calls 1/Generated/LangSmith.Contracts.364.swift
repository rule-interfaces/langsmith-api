public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct WorkspaceMembers: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public var workspaceMembers: LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.WorkspaceMembers { .init(contract: contract, userGroupId: userGroupId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.WorkspaceMembers {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupWorkspaceMembersResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaceMembers.list(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
