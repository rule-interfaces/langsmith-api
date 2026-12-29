import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Oauth {
    public struct Client: Sendable {
        package let contract: LangSmithContracts.API
        package let id: String
    }
}

extension LangSmith.Path.V1.Platform.Oauth {
    public func client(_ id: String) -> LangSmith.Path.V1.Platform.Oauth.Client { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Platform.Oauth.Client {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientView { try await self.contract.v1.platform.oauth.clients.get(id: self.id) }

    public func update(
        allowedScopes: [String]? = nil,
        clientName: String? = nil,
        clientUri: String? = nil,
        disabled: Bool? = nil,
        logoUri: String? = nil,
        policyUri: String? = nil,
        redirectUris: [String]? = nil,
        tosUri: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientView {
        try await self.contract.v1.platform.oauth.clients.update(
            id: self.id,
            LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Update(
                allowedScopes: allowedScopes,
                clientName: clientName,
                clientUri: clientUri,
                disabled: disabled,
                logoUri: logoUri,
                policyUri: policyUri,
                redirectUris: redirectUris,
                tosUri: tosUri
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.oauth.clients.delete(id: self.id) }

    public func rotateSecret() async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientCredentialsResponse { try await self.contract.v1.platform.oauth.clients.rotateSecret(id: self.id) }
}
