import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct Login: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var login: LangSmith.Path.V1.Login { .init(contract: contract) }
}

extension LangSmith.Path.V1.Login {
    public func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.BasicAuthResponse { try await self.contract.v1.login() }
}
