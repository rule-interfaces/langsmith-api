public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current.Members {
    public struct Basic: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public var basic: LangSmith.Path.V1.Orgs.Current.Members.Basic { .init(contract: contract) }
}
