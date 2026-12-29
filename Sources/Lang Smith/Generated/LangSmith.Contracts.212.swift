public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2 {
    public struct Workspaces: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var workspaces: LangSmith.Path.V2.Workspaces { .init(contract: contract) }
}

extension LangSmith.Path.V2.Workspaces {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        includeDeleted: Bool? = nil,
        sortBy: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts.API.V2.Workspaces.Request.ListQuery.SortOrder? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.WorkspacesListWorkspacesResponse {
        try await self.contract.v2.workspaces.list(
            LangSmithContracts.API.V2.Workspaces.Request.ListQuery(pageSize: pageSize, cursor: cursor, includeDeleted: includeDeleted, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}
