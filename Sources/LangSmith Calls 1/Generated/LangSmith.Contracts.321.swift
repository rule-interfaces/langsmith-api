public import LangSmith_Types

extension LangSmith.Path.V1.Platform.Datasets {
    public struct Examples: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Datasets {
    public var examples: LangSmith.Path.V1.Platform.Datasets.Examples { .init(contract: contract) }
}
