public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Ops: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var ops: LangSmith.Path.V1.Platform.Ops { .init(contract: contract) }
}
