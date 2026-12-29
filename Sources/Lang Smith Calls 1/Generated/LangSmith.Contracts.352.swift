public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct Members: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var members: LangSmith.Path.V1.Platform.Orgs.Current.Members { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Members {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        activeIs: Bool? = nil,
        pendingIs: Bool? = nil,
        nameLike: [String]? = nil,
        emailLike: [String]? = nil,
        workspaceNameLike: [String]? = nil,
        organizationRoleLike: [String]? = nil,
        workspaceRoleLike: [String]? = nil,
        provisioningMethod: [LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.ProvisioningMethod]? = nil,
        groupLike: [String]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.OrgsOrgMemberEnriched] {
        try await self.contract.v1.platform.orgs.current.members.list(
            LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery(
                limit: limit,
                offset: offset,
                activeIs: activeIs,
                pendingIs: pendingIs,
                nameLike: nameLike,
                emailLike: emailLike,
                workspaceNameLike: workspaceNameLike,
                organizationRoleLike: organizationRoleLike,
                workspaceRoleLike: workspaceRoleLike,
                provisioningMethod: provisioningMethod,
                groupLike: groupLike
            )
        ).body
    }

    public func listReply(
        limit: Int64? = nil,
        offset: Int64? = nil,
        activeIs: Bool? = nil,
        pendingIs: Bool? = nil,
        nameLike: [String]? = nil,
        emailLike: [String]? = nil,
        workspaceNameLike: [String]? = nil,
        organizationRoleLike: [String]? = nil,
        workspaceRoleLike: [String]? = nil,
        provisioningMethod: [LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery.ProvisioningMethod]? = nil,
        groupLike: [String]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Orgs.Current.Members.Reply.ListHeaders, [LangSmith.OrgsOrgMemberEnriched]> {
        try await self.contract.v1.platform.orgs.current.members.list(
            LangSmithContracts4.V1.Platform.Orgs.Current.Members.Request.ListQuery(
                limit: limit,
                offset: offset,
                activeIs: activeIs,
                pendingIs: pendingIs,
                nameLike: nameLike,
                emailLike: emailLike,
                workspaceNameLike: workspaceNameLike,
                organizationRoleLike: organizationRoleLike,
                workspaceRoleLike: workspaceRoleLike,
                provisioningMethod: provisioningMethod,
                groupLike: groupLike
            )
        )
    }
}
