public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Datasets {
    public struct Public: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Datasets {
    public var `public`: LangSmith.Path.V2.Datasets.Public { .init(contract: contract) }
}
