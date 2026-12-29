public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Thread {
    public struct Stats: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V2.Thread {
    public var stats: LangSmith.Path.V2.Thread.Stats { .init(contract: contract, threadId: threadId) }
}

extension LangSmith.Path.V2.Thread.Stats {
    public func get(
        selects: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery.Selects],
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQuerySingleThreadStatsResponseBody {
        try await self.contract.v2.threads.stats.get(threadId: self.threadId, LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery(selects: selects, sessionId: sessionId, filter: filter))
    }
}
