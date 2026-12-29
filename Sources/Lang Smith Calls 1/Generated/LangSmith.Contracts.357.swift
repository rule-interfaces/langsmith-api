public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct UserGroups: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var userGroups: LangSmith.Path.V1.Platform.Orgs.Current.UserGroups { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroups {
    public func list(
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupsResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.list(
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.ListQuery(
                workspaceId: workspaceId,
                parentUserGroupId: parentUserGroupId,
                identityId: identityId,
                pageSize: pageSize,
                cursor: cursor
            )
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroup {
        try await self.contract.v1.platform.orgs.current.userGroups.create(
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Create(name: name, description: description, parentUserGroupId: parentUserGroupId, workspaceId: workspaceId)
        ).body
    }

    public func createReply(
        name: String,
        description: String? = nil,
        parentUserGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Reply.CreateHeaders, LangSmith.UserGroupsUserGroup> {
        try await self.contract.v1.platform.orgs.current.userGroups.create(
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Create(name: name, description: description, parentUserGroupId: parentUserGroupId, workspaceId: workspaceId)
        )
    }
}
