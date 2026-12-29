public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Stats: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public var stats: LangSmith.Path.V2.Public.ShareToken.Stats { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.Public.ShareToken.Stats {
    public func get(selects: [String]) async throws(LangSmith.Failure) -> LangSmith.ThreadsQuerySingleThreadStatsResponseBody {
        try await self.contract.v2.`public`.threads.stats.get(shareToken: self.shareToken, LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery(selects: selects))
    }

    public func getStream(selects: [String]) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.StreamEvent, LangSmith.Failure> {
        try await self.contract.v2.`public`.threads.stats.getStream(shareToken: self.shareToken, LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery(selects: selects))
    }
}
