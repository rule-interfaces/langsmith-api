public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Hub {
    public struct Repos: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Hub {
    public var repos: LangSmith.Path.V1.Platform.Hub.Repos { .init(contract: contract) }
}
