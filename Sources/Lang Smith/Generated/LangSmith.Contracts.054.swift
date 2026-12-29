public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet {
    public struct Agents: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var agents: LangSmith.Path.V1.Fleet.Agents { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Agents {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        name: String? = nil,
        audience: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.Audience? = nil,
        sortBy: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortOrder? = nil,
        isArchived: Bool? = nil,
        include: String? = nil,
        id: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentsListAgentsResponse {
        try await self.contract.v1.fleet.agents.list(
            LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery(
                pageSize: pageSize,
                cursor: cursor,
                name: name,
                audience: audience,
                sortBy: sortBy,
                sortOrder: sortOrder,
                isArchived: isArchived,
                include: include,
                id: id
            )
        )
    }
}
