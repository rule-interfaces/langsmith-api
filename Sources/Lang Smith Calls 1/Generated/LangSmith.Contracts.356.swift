import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim {
    public struct ScimToken: Sendable {
        package let contract: LangSmithContracts.API
        package let scimTokenId: String
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim {
    public func scimToken(_ scimTokenId: String) -> LangSmith.Path.V1.Platform.Orgs.Current.Scim.ScimToken { .init(contract: contract, scimTokenId: scimTokenId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Scim.ScimToken {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenResponse { try await self.contract.v1.platform.orgs.current.scim.tokens.get(scimTokenId: self.scimTokenId) }

    public func update(description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenResponse {
        try await self.contract.v1.platform.orgs.current.scim.tokens.update(
            scimTokenId: self.scimTokenId,
            LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Update(description: description)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.orgs.current.scim.tokens.delete(scimTokenId: self.scimTokenId) }
}
