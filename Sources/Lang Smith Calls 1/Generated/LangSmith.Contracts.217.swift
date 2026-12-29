public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Experiments: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var experiments: LangSmith.Path.V1.Runs.Experiments { .init(contract: contract) }
}
