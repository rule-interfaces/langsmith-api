public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_4648
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public struct Start: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public var start: LangSmith.Path.V2.Sandbox.Execute.Stream.Start { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream.Start {
    public func callAsFunction(
        command: [String]? = nil,
        commandId: String? = nil,
        cwd: String? = nil,
        env: [String: String]? = nil,
        idleTimeoutSeconds: Int64? = nil,
        killOnDisconnect: Bool? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        shell: String? = nil,
        stdin: IETF.RFC.`4648`.Base64.Bytes? = nil,
        stdinOpen: Bool? = nil,
        timeoutSeconds: Int64? = nil,
        ttlSeconds: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.StreamEvent, LangSmith.Failure> {
        try await self.contract.v2.sandboxes.execute.stream.start(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.RequestValues.CallAsFunction(
                command: command,
                commandId: commandId,
                cwd: cwd,
                env: env,
                idleTimeoutSeconds: idleTimeoutSeconds,
                killOnDisconnect: killOnDisconnect,
                runConfig: runConfig,
                shell: shell,
                stdin: stdin,
                stdinOpen: stdinOpen,
                timeoutSeconds: timeoutSeconds,
                ttlSeconds: ttlSeconds
            )
        )
    }
}
