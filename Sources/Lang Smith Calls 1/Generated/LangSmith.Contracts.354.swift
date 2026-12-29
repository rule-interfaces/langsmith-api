public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct Scim: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var scim: LangSmith.Path.V1.Platform.Orgs.Current.Scim { .init(contract: contract) }
}
