public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.Oauth {
    public struct Register: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var register: LangSmith.Path.Oauth.Register { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Register {
    public func callAsFunction(
        clientName: String? = nil,
        clientUri: String? = nil,
        grantTypes: [String]? = nil,
        logoUri: String? = nil,
        policyUri: String? = nil,
        redirectUris: [String]? = nil,
        responseTypes: [String]? = nil,
        scope: String? = nil,
        tokenEndpointAuthMethod: String? = nil,
        tosUri: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OauthClientRegistrationResponse {
        try await self.contract.oauth.register(
            LangSmithContracts.API.Oauth.Register.RequestValues.CallAsFunction(
                clientName: clientName,
                clientUri: clientUri,
                grantTypes: grantTypes,
                logoUri: logoUri,
                policyUri: policyUri,
                redirectUris: redirectUris,
                responseTypes: responseTypes,
                scope: scope,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                tosUri: tosUri
            )
        )
    }
}
