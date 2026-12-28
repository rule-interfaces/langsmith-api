public import LangSmith_Calls_1
import LangSmith_Contracts_4
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1.Platform.Vendor {
    public struct Account: Sendable {
        package let contract: LangSmithContracts.API
        package let vendorSlug: String
    }
}

extension LangSmith.Path.V1.Platform.Vendor {
    public var account: LangSmith.Path.V1.Platform.Vendor.Account { .init(contract: contract, vendorSlug: vendorSlug) }
}

extension LangSmith.Path.V1.Platform.Vendor.Account {
    public func get() async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeAccountResponseList { try await self.contract.v1.platform.mcpVendors.account.get(vendorSlug: self.vendorSlug) }
}
