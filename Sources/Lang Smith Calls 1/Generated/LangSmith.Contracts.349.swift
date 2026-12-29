public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies {
    public struct Roles: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies {
    public var roles: LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies.Roles { .init(contract: contract) }
}
