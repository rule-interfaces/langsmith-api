public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Vendor {
    public struct Tools: Sendable {
        package let contract: LangSmithContracts.API
        package let vendorSlug: String
    }
}

extension LangSmith.Path.V1.Platform.Vendor {
    public var tools: LangSmith.Path.V1.Platform.Vendor.Tools { .init(contract: contract, vendorSlug: vendorSlug) }
}

extension LangSmith.Path.V1.Platform.Vendor.Tools {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.McpVendorsListVendorToolsResponse {
        try await self.contract.v1.platform.mcpVendors.tools.list(vendorSlug: self.vendorSlug, LangSmithContracts4.V1.Platform.McpVendors.Tools.Request.ListQuery(limit: limit, offset: offset))
    }
}
