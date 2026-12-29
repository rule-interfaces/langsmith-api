public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Datasets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var datasets: LangSmith.Path.V1.Platform.Datasets { .init(contract: contract) }
}
