public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public struct Stdin: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public var stdin: LangSmith.Path.V2.Sandbox.Execute.Stream.Stdin { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream.Stdin {
    public func callAsFunction(
        _ query: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunctionQuery,
        _ request: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.RequestValues.CallAsFunction
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecStreamStdinResponse {
        try await self.contract.v2.sandboxes.execute.stream.stdin(sandboxId: self.sandboxId, query, request)
    }
}
