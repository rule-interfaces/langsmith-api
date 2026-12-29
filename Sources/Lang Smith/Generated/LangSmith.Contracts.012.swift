public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct Tools: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var tools: LangSmith.Path.V1.Platform.Tools { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Tools {
    public func list(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ToolsListToolsResponse {
        try await self.contract.v1.platform.tools.list(LangSmithContracts4.V1.Platform.Tools.Request.ListQuery(limit: limit, offset: offset, query: query))
    }

    public func create(
        description: String,
        handle: String,
        name: String,
        parameters: JSON,
        enabled: Bool? = nil,
        metadata: JSON? = nil,
        returns: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ToolsTool {
        try await self.contract.v1.platform.tools.create(
            LangSmithContracts4.V1.Platform.Tools.Request.Create(description: description, handle: handle, name: name, parameters: parameters, enabled: enabled, metadata: metadata, returns: returns)
        )
    }
}
