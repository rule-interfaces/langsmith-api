public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Runs.Item {
    public struct Share: Sendable {
        package let contract: LangSmithContracts.API
        package let traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Runs.Item {
    public var share: LangSmith.Path.V2.Runs.Item.Share { .init(contract: contract, traceId: traceId) }
}

extension LangSmith.Path.V2.Runs.Item.Share {
    public func delete(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) {
        try await self.contract.v2.runs.share.delete(traceId: self.traceId, LangSmithContracts.API.V2.Runs.Share.Request.Delete(sessionId: sessionId))
    }
}
