public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Vendor {
    public struct Settings: Sendable {
        package let contract: LangSmithContracts.API
        package let vendorSlug: String
    }
}

extension LangSmith.Path.V1.Platform.Vendor {
    public var settings: LangSmith.Path.V1.Platform.Vendor.Settings { .init(contract: contract, vendorSlug: vendorSlug) }
}

extension LangSmith.Path.V1.Platform.Vendor.Settings {
    public func get() async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse { try await self.contract.v1.platform.mcpVendors.settings.get(vendorSlug: self.vendorSlug) }

    public func create(organizationId: String? = nil, projectId: String? = nil) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse {
        try await self.contract.v1.platform.mcpVendors.settings.create(
            vendorSlug: self.vendorSlug,
            LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Create(organizationId: organizationId, projectId: projectId)
        )
    }

    public func replace(organizationId: String? = nil, projectId: String? = nil) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse {
        try await self.contract.v1.platform.mcpVendors.settings.replace(
            vendorSlug: self.vendorSlug,
            LangSmithContracts4.V1.Platform.McpVendors.Settings.Request.Replace(organizationId: organizationId, projectId: projectId)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeSettingsResponse { try await self.contract.v1.platform.mcpVendors.settings.delete(vendorSlug: self.vendorSlug) }
}
