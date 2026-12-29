public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct LoginMethods: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var loginMethods: LangSmith.Path.V1.Orgs.Current.LoginMethods { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.LoginMethods {
    public func update(ssoOnly: Bool? = nil, oidcLoginEnabled: Bool? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.loginMethods.update(LangSmithContracts1.V1.Orgs.Current.LoginMethods.Request.Update(ssoOnly: ssoOnly, oidcLoginEnabled: oidcLoginEnabled))
    }
}
