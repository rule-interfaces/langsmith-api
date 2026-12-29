public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct User: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var user: LangSmith.Path.V1.Orgs.Current.User { .init(contract: contract) }
}
