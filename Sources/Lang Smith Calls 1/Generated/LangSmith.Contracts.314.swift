public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Platform: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var platform: LangSmith.Path.V1.Platform { .init(contract: contract) }
}
