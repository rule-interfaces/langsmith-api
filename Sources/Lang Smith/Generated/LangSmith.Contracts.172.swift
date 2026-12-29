public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Public.ShareToken.Trace {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken.Trace {
    public var runs: LangSmith.Path.V2.Public.ShareToken.Trace.Runs { .init(contract: contract, shareToken: shareToken, traceId: traceId) }
}

extension LangSmith.Path.V2.Public.ShareToken.Trace.Runs {
    public func get(selects: [String]) async throws(LangSmith.Failure) -> LangSmith.ThreadsPublicSharedThreadTraceRunsResponseBody {
        try await self.contract.v2.`public`.threads.traces.runs.get(
            shareToken: self.shareToken,
            traceId: self.traceId,
            LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery(selects: selects)
        )
    }

    public func getStream(selects: [String]) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.StreamEvent, LangSmith.Failure> {
        try await self.contract.v2.`public`.threads.traces.runs.getStream(
            shareToken: self.shareToken,
            traceId: self.traceId,
            LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery(selects: selects)
        )
    }
}
