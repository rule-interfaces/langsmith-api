public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform {
    public struct Vendor: Sendable {
        package let contract: LangSmithContracts.API
        package let vendorSlug: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func vendor(_ vendorSlug: String) -> LangSmith.Path.V1.Platform.Vendor { .init(contract: contract, vendorSlug: vendorSlug) }
}

extension LangSmith.Path.V1.Platform.Vendor {
    public func get() async throws(LangSmith.Failure) -> LangSmith.McpVendorsGetMcpVendorResponse { try await self.contract.v1.platform.mcpVendors.get(vendorSlug: self.vendorSlug) }
}
