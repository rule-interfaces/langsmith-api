import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim {
    public struct Tokens: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim {
    public var tokens: LangSmith.Path.V1.Platform.Orgs.Current.Scim.Tokens { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim.Tokens {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.ScimScimTokenResponse] { try await self.contract.v1.platform.orgs.current.scim.tokens.list() }

    public func create(description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenSensitiveResponse {
        try await self.contract.v1.platform.orgs.current.scim.tokens.create(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Create(description: description))
    }
}
