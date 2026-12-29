public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Mcp {
    public struct Tools: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Mcp {
    public var tools: LangSmith.Path.V1.Mcp.Tools { .init(contract: contract) }
}

extension LangSmith.Path.V1.Mcp.Tools {
    public func get(
        url: String,
        oauthProviderId: String? = nil,
        lsUserId: String? = nil,
        agentId: String? = nil,
        forceRefresh: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.McpToolsResponse {
        try await self.contract.v1.mcp.tools.get(
            LangSmithContracts3.V1.Mcp.Tools.Request.GetQuery(url: url, oauthProviderId: oauthProviderId, lsUserId: lsUserId, agentId: agentId, forceRefresh: forceRefresh)
        )
    }

    public func delete(url: String, oauthProviderId: String? = nil, lsUserId: String? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.mcp.tools.delete(LangSmithContracts3.V1.Mcp.Tools.Request.DeleteQuery(url: url, oauthProviderId: oauthProviderId, lsUserId: lsUserId))
    }
}
