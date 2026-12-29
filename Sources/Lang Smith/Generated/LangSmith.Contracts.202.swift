public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes {
    public struct Snapshot: Sendable {
        package let contract: LangSmithContracts.API
        package let snapshotId: String
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public func snapshot(_ snapshotId: String) -> LangSmith.Path.V2.Sandboxes.Snapshot { .init(contract: contract, snapshotId: snapshotId) }
}

extension LangSmith.Path.V2.Sandboxes.Snapshot {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotResponse { try await self.contract.v2.sandboxes.snapshots.get(snapshotId: self.snapshotId) }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.snapshots.delete(snapshotId: self.snapshotId) }
}
