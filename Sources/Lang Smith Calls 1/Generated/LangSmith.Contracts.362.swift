public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct AccessPolicies: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public var accessPolicies: LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.AccessPolicies { .init(contract: contract, userGroupId: userGroupId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.AccessPolicies {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UserGroupsListUserGroupAccessPoliciesResponse {
        try await self.contract.v1.platform.orgs.current.userGroups.accessPolicies.list(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(
        accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroupAccessPolicy {
        try await self.contract.v1.platform.orgs.current.userGroups.accessPolicies.create(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.Create(accessPolicyId: accessPolicyId, workspaceId: workspaceId)
        ).body
    }

    public func createReply(
        accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Reply.CreateHeaders, LangSmith.UserGroupsUserGroupAccessPolicy> {
        try await self.contract.v1.platform.orgs.current.userGroups.accessPolicies.create(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.Create(accessPolicyId: accessPolicyId, workspaceId: workspaceId)
        )
    }
}
