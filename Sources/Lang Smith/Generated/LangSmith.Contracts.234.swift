public import HTTP
public import HTTP_Router_Stream
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public struct Resume: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream {
    public var resume: LangSmith.Path.V2.Sandbox.Execute.Stream.Resume { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Execute.Stream.Resume {
    public func callAsFunction(
        commandId: String? = nil,
        stderrOffset: Int64? = nil,
        stdoutOffset: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.StreamEvent, LangSmith.Failure> {
        try await self.contract.v2.sandboxes.execute.stream.resume(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.RequestValues.CallAsFunction(commandId: commandId, stderrOffset: stderrOffset, stdoutOffset: stdoutOffset)
        )
    }
}
