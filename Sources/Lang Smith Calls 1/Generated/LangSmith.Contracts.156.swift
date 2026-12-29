public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current.Members {
    public struct Active: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public var active: LangSmith.Path.V1.Orgs.Current.Members.Active { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members.Active {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        emails: [String]? = nil,
        q: String? = nil,
        sortByDesc: Bool? = nil,
        lsUserIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        userIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        isDisabled: Bool? = nil,
        sortBy: LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.SortBy? = nil,
        needsOidcSsoSignIn: Bool? = nil,
        provisioningMethod: [LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery.ProvisioningMethod]? = nil,
        groupLike: [String]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.OrgMemberIdentity] {
        try await self.contract.v1.orgs.current.members.active.list(
            LangSmithContracts1.V1.Orgs.Current.Members.Active.Request.ListQuery(
                limit: limit,
                offset: offset,
                emails: emails,
                q: q,
                sortByDesc: sortByDesc,
                lsUserIds: lsUserIds,
                userIds: userIds,
                isDisabled: isDisabled,
                sortBy: sortBy,
                needsOidcSsoSignIn: needsOidcSsoSignIn,
                provisioningMethod: provisioningMethod,
                groupLike: groupLike
            )
        )
    }
}
