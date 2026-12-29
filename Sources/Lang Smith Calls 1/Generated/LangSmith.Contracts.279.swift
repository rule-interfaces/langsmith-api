import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Sso {
    public struct EmailLookup: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso {
    public var emailLookup: LangSmith.Path.V1.Sso.EmailLookup { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sso.EmailLookup {
    public func callAsFunction(email: String) async throws(LangSmith.Failure) -> [LangSmith.SSOProviderSlim] {
        try await self.contract.v1.sso.emailLookup(LangSmithContracts3.V1.Sso.EmailLookup.RequestValues.CallAsFunction(email: email))
    }
}
