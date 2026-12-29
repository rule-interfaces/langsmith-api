public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.Auth {
    public struct Public: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Auth {
    public var `public`: LangSmith.Path.Auth.Public { .init(contract: contract) }
}

extension LangSmith.Path.Auth.Public {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AuthnPublicAuthInfo { try await self.contract.auth.`public`.get() }
}
