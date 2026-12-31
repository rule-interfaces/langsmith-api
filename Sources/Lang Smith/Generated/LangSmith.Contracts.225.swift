public import IETF_RFC_4648
public import Lang_Smith_Calls_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox {
    public struct Commands: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var commands: LangSmith.Path.V2.Sandbox.Commands { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Commands {
    public func create(
        command: [String],
        commandId: String? = nil,
        keepAlive: Bool? = nil,
        onExit: LangSmith.SandboxesCommandExitWebhook? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        shell: String? = nil,
        stdin: IETF.RFC.`4648`.Base64.Bytes? = nil,
        timeoutSeconds: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesStartCommandResponse {
        try await self.contract.v2.sandboxes.commands.create(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Commands.Request.Create(
                command: command,
                commandId: commandId,
                keepAlive: keepAlive,
                onExit: onExit,
                runConfig: runConfig,
                shell: shell,
                stdin: stdin,
                timeoutSeconds: timeoutSeconds
            )
        )
    }
}
