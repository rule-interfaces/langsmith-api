public import Lang_Smith_Calls_1

extension LangSmith.Path.Orgs {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Orgs {
    public var current: LangSmith.Path.Orgs.Current { .init(contract: contract) }
}
