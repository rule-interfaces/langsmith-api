public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes.Box {
    public struct Status: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Box {
    public var status: LangSmith.Path.V2.Sandboxes.Box.Status { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Box.Status {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxStatusResponse { try await self.contract.v2.sandboxes.boxes.status.get(name: self.name) }
}
