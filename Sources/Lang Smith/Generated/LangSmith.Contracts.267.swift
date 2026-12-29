public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.Oauth {
    public struct ClientStep: Sendable {
        package let contract: LangSmithContracts.API
        package let clientId: String
    }
}

extension LangSmith.Path.Oauth {
    public func client(_ clientId: String) -> LangSmith.Path.Oauth.ClientStep { .init(contract: contract, clientId: clientId) }
}

extension LangSmith.Path.Oauth.ClientStep {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthClientPublicMetadata { try await self.contract.oauth.client.get(clientId: self.clientId) }
}
