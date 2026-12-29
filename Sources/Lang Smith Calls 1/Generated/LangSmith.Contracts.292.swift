import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Settings {
    public struct Handle: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Settings {
    public var handle: LangSmith.Path.V1.Settings.Handle { .init(contract: contract) }
}

extension LangSmith.Path.V1.Settings.Handle {
    public func create(tenantHandle: String) async throws(LangSmith.Failure) -> LangSmith.TenantForUser {
        try await self.contract.v1.settings.handle.create(LangSmithContracts3.V1.Settings.Handle.Request.Create(tenantHandle: tenantHandle))
    }
}
