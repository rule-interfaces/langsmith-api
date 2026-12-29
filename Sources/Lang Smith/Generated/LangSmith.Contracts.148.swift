public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.WellKnown {
    public struct OpenidConfiguration: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.WellKnown {
    public var openidConfiguration: LangSmith.Path.WellKnown.OpenidConfiguration { .init(contract: contract) }
}

extension LangSmith.Path.WellKnown.OpenidConfiguration {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthOIDCProviderMetadata { try await self.contract.wellKnown.openidConfiguration.get() }
}
