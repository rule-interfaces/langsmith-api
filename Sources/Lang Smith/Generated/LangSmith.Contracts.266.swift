public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.Oauth {
    public struct Token: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var token: LangSmith.Path.Oauth.Token { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Token {
    public func create(
        grantType: String,
        clientId: String,
        code: String? = nil,
        codeVerifier: String? = nil,
        redirectUri: String? = nil,
        deviceCode: String? = nil,
        refreshToken: String? = nil,
        clientAssertionType: String? = nil,
        clientAssertion: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OauthTokenResponse {
        try await self.contract.oauth.token.create(
            LangSmithContracts.API.Oauth.Token.Request.Create(
                grantType: grantType,
                clientId: clientId,
                code: code,
                codeVerifier: codeVerifier,
                redirectUri: redirectUri,
                deviceCode: deviceCode,
                refreshToken: refreshToken,
                clientAssertionType: clientAssertionType,
                clientAssertion: clientAssertion
            )
        )
    }
}
