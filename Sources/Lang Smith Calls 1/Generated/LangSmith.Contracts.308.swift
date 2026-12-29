public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Agents: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var agents: LangSmith.Path.V1.Agents { .init(contract: contract) }
}

extension LangSmith.Path.V1.Agents {
    public func list(
        pageSize: Int64? = nil,
        includeCount: Bool? = nil,
        cursor: String? = nil,
        sortBy: LangSmithContracts3.V1.Agents.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts3.V1.Agents.Request.ListQuery.SortOrder? = nil,
        id: [String]? = nil,
        name: String? = nil,
        search: String? = nil,
        sourceType: LangSmithContracts3.V1.Agents.Request.ListQuery.SourceType? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgentListResponse {
        try await self.contract.v1.agents.list(
            LangSmithContracts3.V1.Agents.Request.ListQuery(
                pageSize: pageSize,
                includeCount: includeCount,
                cursor: cursor,
                sortBy: sortBy,
                sortOrder: sortOrder,
                id: id,
                name: name,
                search: search,
                sourceType: sourceType
            )
        )
    }

    public func create(
        id: String,
        sourceType: LangSmithContracts3.V1.Agents.Request.Create.SourceType,
        agentType: LangSmithContracts3.V1.Agents.Request.Create.AgentType? = nil,
        name: String? = nil,
        productionOnly: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgent {
        try await self.contract.v1.agents.create(LangSmithContracts3.V1.Agents.Request.Create(id: id, sourceType: sourceType, agentType: agentType, name: name, productionOnly: productionOnly)).body
    }

    public func createReply(
        id: String,
        sourceType: LangSmithContracts3.V1.Agents.Request.Create.SourceType,
        agentType: LangSmithContracts3.V1.Agents.Request.Create.AgentType? = nil,
        name: String? = nil,
        productionOnly: Bool? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.Agents.Reply.CreateHeaders, LangSmith.AgentplatformAgent> {
        try await self.contract.v1.agents.create(LangSmithContracts3.V1.Agents.Request.Create(id: id, sourceType: sourceType, agentType: agentType, name: name, productionOnly: productionOnly))
    }
}
