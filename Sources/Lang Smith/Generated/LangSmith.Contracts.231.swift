public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox {
    public struct Execute: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var execute: LangSmith.Path.V2.Sandbox.Execute { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute {
    public func callAsFunction(
        command: [String]? = nil,
        cwd: String? = nil,
        env: [String: String]? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        shell: String? = nil,
        timeoutSeconds: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecResponse {
        try await self.contract.v2.sandboxes.execute(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Execute.RequestValues.CallAsFunction(command: command, cwd: cwd, env: env, runConfig: runConfig, shell: shell, timeoutSeconds: timeoutSeconds)
        )
    }
}
