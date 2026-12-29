public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Hub: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var hub: LangSmith.Path.V1.Hub { .init(contract: contract) }
}
