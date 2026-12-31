public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Sandboxes {
    public struct SnapshotsByName: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var snapshotsByName: LangSmith.Path.V2.Sandboxes.SnapshotsByName { .init(contract: contract) }
}
