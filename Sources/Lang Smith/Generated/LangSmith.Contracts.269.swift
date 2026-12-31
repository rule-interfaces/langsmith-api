public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Repos: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var repos: LangSmith.Path.Repos { .init(contract: contract) }
}
