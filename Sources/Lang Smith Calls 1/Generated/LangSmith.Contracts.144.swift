import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current {
    public struct Setup: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var setup: LangSmith.Path.V1.Orgs.Current.Setup { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Setup {
    public func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.StripeSetupIntentResponse { try await self.contract.v1.orgs.current.setup() }
}
