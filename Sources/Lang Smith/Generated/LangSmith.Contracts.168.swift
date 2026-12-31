public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Trace: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public func trace(_ traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Public.ShareToken.Trace { .init(contract: contract, shareToken: shareToken, traceId: traceId) }
}
