public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox {
    public struct Command: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
        package let commandId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public func command(_ commandId: String) -> LangSmith.Path.V2.Sandbox.Command { .init(contract: contract, sandboxId: sandboxId, commandId: commandId) }
}

extension LangSmith.Path.V2.Sandbox.Command {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistory { try await self.contract.v2.sandboxes.commands.get(sandboxId: self.sandboxId, commandId: self.commandId) }
}
