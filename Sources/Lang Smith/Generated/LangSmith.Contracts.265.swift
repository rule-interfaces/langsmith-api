public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Oauth {
    public struct Revoke: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var revoke: LangSmith.Path.Oauth.Revoke { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Revoke {
    public func callAsFunction(token: String) async throws(LangSmith.Failure) { try await self.contract.oauth.revoke(LangSmithContracts.API.Oauth.Revoke.RequestValues.CallAsFunction(token: token)) }
}
