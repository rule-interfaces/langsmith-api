public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Traces: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public var traces: LangSmith.Path.V2.Public.ShareToken.Traces { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.Public.ShareToken.Traces {
    public func list(selects: [String], cursor: String? = nil, pageSize: Int64? = nil, order: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadTracesResponseBody {
        try await self.contract.v2.`public`.threads.traces.list(
            shareToken: self.shareToken,
            LangSmithContracts.API.V2.Public.Threads.Traces.Request.ListQuery(selects: selects, cursor: cursor, pageSize: pageSize, order: order)
        )
    }
}
