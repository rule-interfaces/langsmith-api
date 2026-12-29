public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public struct Pending: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public var pending: LangSmith.Path.V1.Workspaces.Current.Members.Pending { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Members.Pending {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        emails: [String]? = nil,
        q: String? = nil,
        sortByDesc: Bool? = nil,
        sortBy: LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery.SortBy? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.PendingIdentity] {
        try await self.contract.v1.workspaces.current.members.pending.list(
            LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Request.ListQuery(limit: limit, offset: offset, emails: emails, q: q, sortByDesc: sortByDesc, sortBy: sortBy)
        )
    }
}
