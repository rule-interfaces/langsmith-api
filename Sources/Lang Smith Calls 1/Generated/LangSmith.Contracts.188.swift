public import Lang_Smith_Types

extension LangSmith.Path.V1.Examples {
    public struct Upload: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Examples {
    public var upload: LangSmith.Path.V1.Examples.Upload { .init(contract: contract) }
}
