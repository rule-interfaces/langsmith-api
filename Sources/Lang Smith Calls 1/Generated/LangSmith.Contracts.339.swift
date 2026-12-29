import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Oauth {
    public struct AuthorizedApps: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Oauth {
    public var authorizedApps: LangSmith.Path.V1.Platform.Oauth.AuthorizedApps { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Oauth.AuthorizedApps {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.OauthAuthorizedAppView] { try await self.contract.v1.platform.oauth.authorizedApps.list() }
}
