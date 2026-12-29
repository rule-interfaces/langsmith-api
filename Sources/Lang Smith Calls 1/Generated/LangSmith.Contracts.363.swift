public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct Members: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public var members: LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Members { .init(contract: contract, userGroupId: userGroupId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Members {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupMembersResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.members.list(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(identityIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> LangSmith.UserGroupsAddUserGroupMembersResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.members.create(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Request.Create(identityIds: identityIds)
        )
    }
}
