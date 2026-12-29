public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Vendor {
    public struct McpServers: Sendable {
        package let contract: LangSmithContracts.API
        package let vendorSlug: String
    }
}

extension LangSmith.Path.V1.Platform.Vendor {
    public var mcpServers: LangSmith.Path.V1.Platform.Vendor.McpServers { .init(contract: contract, vendorSlug: vendorSlug) }
}

extension LangSmith.Path.V1.Platform.Vendor.McpServers {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.McpVendorsListMcpGatewaysResponse {
        try await self.contract.v1.platform.mcpVendors.mcpServers.list(
            vendorSlug: self.vendorSlug,
            LangSmithContracts4.V1.Platform.McpVendors.McpServers.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}
