import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Oauth {
    public struct Clients: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Oauth {
    public var clients: LangSmith.Path.V1.Platform.Oauth.Clients { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Oauth.Clients {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientListResponse { try await self.contract.v1.platform.oauth.clients.get() }

    public func create(
        allowedScopes: [String]? = nil,
        clientName: String? = nil,
        clientType: String? = nil,
        clientUri: String? = nil,
        grantTypes: [String]? = nil,
        logoUri: String? = nil,
        policyUri: String? = nil,
        redirectUris: [String]? = nil,
        tosUri: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientCredentialsResponse {
        try await self.contract.v1.platform.oauth.clients.create(
            LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Create(
                allowedScopes: allowedScopes,
                clientName: clientName,
                clientType: clientType,
                clientUri: clientUri,
                grantTypes: grantTypes,
                logoUri: logoUri,
                policyUri: policyUri,
                redirectUris: redirectUris,
                tosUri: tosUri
            )
        )
    }
}
