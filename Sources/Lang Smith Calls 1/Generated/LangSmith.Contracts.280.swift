import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Sso {
    public struct SsoLogin: Sendable {
        package let contract: LangSmithContracts.API
        package let ssoLoginSlug: String
    }
}

extension LangSmith.Path.V1.Sso {
    public func ssoLogin(_ ssoLoginSlug: String) -> LangSmith.Path.V1.Sso.SsoLogin { .init(contract: contract, ssoLoginSlug: ssoLoginSlug) }
}

extension LangSmith.Path.V1.Sso.SsoLogin {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.SSOProviderSlim] { try await self.contract.v1.sso.settings.list(ssoLoginSlug: self.ssoLoginSlug) }
}
