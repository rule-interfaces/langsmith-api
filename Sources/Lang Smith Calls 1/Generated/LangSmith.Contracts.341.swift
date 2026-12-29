import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Oauth {
    public struct AuthorizedApp: Sendable {
        package let contract: LangSmithContracts.API
        package let clientId: String
    }
}

extension LangSmith.Path.V1.Platform.Oauth {
    public func authorizedApp(_ clientId: String) -> LangSmith.Path.V1.Platform.Oauth.AuthorizedApp { .init(contract: contract, clientId: clientId) }
}

extension LangSmith.Path.V1.Platform.Oauth.AuthorizedApp {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.oauth.authorizedApps.delete(clientId: self.clientId) }
}
