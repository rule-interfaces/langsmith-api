public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs {
    public struct Members: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs {
    public var members: LangSmith.Path.V1.Orgs.Members { .init(contract: contract) }
}
