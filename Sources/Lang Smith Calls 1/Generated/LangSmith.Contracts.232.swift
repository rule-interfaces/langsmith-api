public import Lang_Smith_Types

extension LangSmith.Path.V1.Public {
    public struct Datasets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Public {
    public var datasets: LangSmith.Path.V1.Public.Datasets { .init(contract: contract) }
}
