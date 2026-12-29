public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Public: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var `public`: LangSmith.Path.V1.Public { .init(contract: contract) }
}
