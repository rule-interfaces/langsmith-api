public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Messages: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public var messages: LangSmith.Path.V2.Public.ShareToken.Messages { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.Public.ShareToken.Messages {
    public func get(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.StreamEvent, LangSmith.Failure> {
        try await self.contract.v2.`public`.threads.messages.get(
            shareToken: self.shareToken,
            LangSmithContracts.API.V2.Public.Threads.Messages.Request.GetQuery(pageSize: pageSize, cursor: cursor, traceId: traceId)
        )
    }
}
