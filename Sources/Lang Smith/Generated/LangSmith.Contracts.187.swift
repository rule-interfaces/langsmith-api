public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.SnapshotsByName {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.SnapshotsByName {
    public func callAsFunction(_ name: String) -> LangSmith.Path.V2.Sandboxes.SnapshotsByName.Item { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.SnapshotsByName.Item {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotNameResponse { try await self.contract.v2.sandboxes.snapshotsByName.get(name: self.name) }
}
