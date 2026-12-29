public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Members {
    public struct Pending: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public var pending: LangSmith.Path.V1.Orgs.Current.Members.Pending { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members.Pending {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        emails: [String]? = nil,
        q: String? = nil,
        sortByDesc: Bool? = nil,
        sortBy: LangSmithContracts1.V1.Orgs.Current.Members.Pending.Request.ListQuery.SortBy? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.OrgPendingIdentity] {
        try await self.contract.v1.orgs.current.members.pending.list(
            LangSmithContracts1.V1.Orgs.Current.Members.Pending.Request.ListQuery(limit: limit, offset: offset, emails: emails, q: q, sortByDesc: sortByDesc, sortBy: sortBy)
        )
    }
}
