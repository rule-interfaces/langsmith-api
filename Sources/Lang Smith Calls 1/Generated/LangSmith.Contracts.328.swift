public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Hub: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var hub: LangSmith.Path.V1.Platform.Hub { .init(contract: contract) }
}
