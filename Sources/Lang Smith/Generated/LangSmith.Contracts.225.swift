public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2 {
    public struct Run: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2 {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Run { .init(contract: contract, runId: runId) }
}

extension LangSmith.Path.V2.Run {
    public func get(
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        selects: [LangSmithContracts.API.V2.Runs.Request.GetQuery.Selects]? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryRunResponse {
        try await self.contract.v2.runs.get(runId: self.runId, LangSmithContracts.API.V2.Runs.Request.GetQuery(projectId: projectId, selects: selects, startTime: startTime))
    }

    public func share(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(LangSmith.Failure) -> LangSmith.ShareCreateShareTokenResponseBody {
        try await self.contract.v2.runs.shareRunId(runId: self.runId, LangSmithContracts.API.V2.Runs.Request.ShareRunId(sessionId: sessionId, traceId: traceId))
    }
}
