import LangSmith_Contracts_3
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1 {
    public struct Settings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var settings: LangSmith.Path.V1.Settings { .init(contract: contract) }
}

extension LangSmith.Path.V1.Settings {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TenantForUser { try await self.contract.v1.settings.get() }
}
