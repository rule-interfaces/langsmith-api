public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Run: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Public.ShareToken.Run { .init(contract: contract, shareToken: shareToken, runId: runId) }
}

extension LangSmith.Path.V2.Public.ShareToken.Run {
    public func get(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, selects: [String]) async throws(LangSmith.Failure) -> LangSmith.QueryRunResponse {
        try await self.contract.v2.`public`.threads.runs.get(
            shareToken: self.shareToken,
            runId: self.runId,
            LangSmithContracts.API.V2.Public.Threads.Runs.Request.GetQuery(startTime: startTime, selects: selects)
        )
    }
}
