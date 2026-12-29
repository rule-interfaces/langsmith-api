public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox.Execute {
    public struct Ws: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute {
    public var ws: LangSmith.Path.V2.Sandbox.Execute.Ws { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute.Ws {
    public func get() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.execute.ws.get(sandboxId: self.sandboxId) }
}
