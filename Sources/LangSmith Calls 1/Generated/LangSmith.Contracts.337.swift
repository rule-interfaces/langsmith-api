import LangSmith_Contracts_4
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct McpVendors: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var mcpVendors: LangSmith.Path.V1.Platform.McpVendors { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.McpVendors {
    public func get() async throws(LangSmith.Failure) -> LangSmith.McpVendorsListMcpVendorsResponse { try await self.contract.v1.platform.mcpVendors.get() }
}
