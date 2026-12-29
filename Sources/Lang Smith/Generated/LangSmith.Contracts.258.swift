public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Oauth {
    public struct Authorize: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var authorize: LangSmith.Path.Oauth.Authorize { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Authorize {
    public func get(responseType: String, clientId: String, redirectUri: String, codeChallenge: String, codeChallengeMethod: String, state: String? = nil) async throws(LangSmith.Failure) {
        _ = try await self.contract.oauth.authorize.get(
            LangSmithContracts.API.Oauth.Authorize.Request.GetQuery(
                responseType: responseType,
                clientId: clientId,
                redirectUri: redirectUri,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                state: state
            )
        )
    }

    public func getReply(
        responseType: String,
        clientId: String,
        redirectUri: String,
        codeChallenge: String,
        codeChallengeMethod: String,
        state: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.oauth.authorize.get(
            LangSmithContracts.API.Oauth.Authorize.Request.GetQuery(
                responseType: responseType,
                clientId: clientId,
                redirectUri: redirectUri,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                state: state
            )
        )
    }
}
