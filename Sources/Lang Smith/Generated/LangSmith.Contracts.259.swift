public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Oauth.Authorize {
    public struct Approve: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth.Authorize {
    public var approve: LangSmith.Path.Oauth.Authorize.Approve { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Authorize.Approve {
    public func callAsFunction(
        organizationId: String,
        clientId: String,
        redirectUri: String,
        codeChallenge: String,
        codeChallengeMethod: String,
        workspaceId: String? = nil,
        state: String? = nil
    ) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.oauth.authorize.approve(
            LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues.CallAsFunction(
                organizationId: organizationId,
                clientId: clientId,
                redirectUri: redirectUri,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                workspaceId: workspaceId,
                state: state
            )
        )
    }
}
