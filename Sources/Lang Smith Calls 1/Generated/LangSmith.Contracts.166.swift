import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.User {
    public struct LoginMethods: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.User {
    public var loginMethods: LangSmith.Path.V1.Orgs.Current.User.LoginMethods { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.User.LoginMethods {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.ProviderUserSlim] { try await self.contract.v1.orgs.current.user.loginMethods.list() }
}
