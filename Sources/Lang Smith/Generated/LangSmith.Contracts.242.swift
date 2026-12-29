public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox.Command {
    public struct Output: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
        package let commandId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Command {
    public var output: LangSmith.Path.V2.Sandbox.Command.Output { .init(contract: contract, sandboxId: sandboxId, commandId: commandId) }
}

extension LangSmith.Path.V2.Sandbox.Command.Output {
    public func get(cursor: String? = nil, maxBytesPerStream: Int64? = nil, maxEventsPerStream: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistoryOutputResponse {
        try await self.contract.v2.sandboxes.commands.output.get(
            sandboxId: self.sandboxId,
            commandId: self.commandId,
            LangSmithContracts.API.V2.Sandboxes.Commands.Output.Request.GetQuery(cursor: cursor, maxBytesPerStream: maxBytesPerStream, maxEventsPerStream: maxEventsPerStream)
        )
    }
}
