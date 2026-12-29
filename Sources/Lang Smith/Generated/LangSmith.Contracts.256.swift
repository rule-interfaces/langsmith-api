public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Me {
    public struct ProviderType: Sendable {
        package let contract: LangSmithContracts.API
        package let providerType: String
    }
}

extension LangSmith.Path.Me {
    public func providerType(_ providerType: String) -> LangSmith.Path.Me.ProviderType { .init(contract: contract, providerType: providerType) }
}

extension LangSmith.Path.Me.ProviderType {
    public func get() async throws(LangSmith.Failure) -> String { try await self.contract.me.providers.get(providerType: self.providerType) }
}
