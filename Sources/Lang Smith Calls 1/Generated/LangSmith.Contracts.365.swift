public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct Workspaces: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public var workspaces: LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Workspaces { .init(contract: contract, userGroupId: userGroupId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Workspaces {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupWorkspaceGrantsResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.list(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupWorkspaceGrant {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.create(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Create(roleId: roleId, workspaceId: workspaceId)
        ).body
    }

    public func createReply(
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Reply.CreateHeaders, LangSmith.UserGroupsUserGroupWorkspaceGrant> {
        try await self.contract.v1.platform.orgs.current.userGroups.workspaces.create(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Request.Create(roleId: roleId, workspaceId: workspaceId)
        )
    }
}
