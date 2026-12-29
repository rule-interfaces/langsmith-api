public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Ops {
    public struct Backfills: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Ops {
    public var backfills: LangSmith.Path.V1.Platform.Ops.Backfills { .init(contract: contract) }
}
