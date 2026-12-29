public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct Roles: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var roles: LangSmith.Path.V1.Platform.Orgs.Current.Roles { .init(contract: contract) }
}
