public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.WellKnown {
    public struct OauthAuthorizationServer: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.WellKnown {
    public var oauthAuthorizationServer: LangSmith.Path.WellKnown.OauthAuthorizationServer { .init(contract: contract) }
}

extension LangSmith.Path.WellKnown.OauthAuthorizationServer {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthAuthorizationServerMetadata { try await self.contract.wellKnown.oauthAuthorizationServer.get() }
}
