public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Commits: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var commits: LangSmith.Path.V1.Commits { .init(contract: contract) }
}
