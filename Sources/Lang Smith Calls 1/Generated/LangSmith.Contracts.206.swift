public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Threads: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var threads: LangSmith.Path.V1.Runs.Threads { .init(contract: contract) }
}
