public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public struct Kill: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public var kill: LangSmith.Path.V2.Sandbox.Execute.Stream.Kill { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream.Kill {
    public func callAsFunction(commandId: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecStreamExit {
        try await self.contract.v2.sandboxes.execute.stream.kill(sandboxId: self.sandboxId, LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.RequestValues.CallAsFunction(commandId: commandId))
    }
}
