public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V2.Run {
    public struct Url: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Run {
    public var url: LangSmith.Path.V2.Run.Url { .init(contract: contract, runId: runId) }
}

extension LangSmith.Path.V2.Run.Url {
    public func get(projectId: String, traceId: String, startTime: String? = nil) async throws(LangSmith.Failure) -> LangSmith.QueryRunURLResponse {
        try await self.contract.v2.runs.url.get(runId: self.runId, LangSmithContracts.API.V2.Runs.Url.Request.GetQuery(projectId: projectId, traceId: traceId, startTime: startTime))
    }
}
