public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Traces {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Traces {
    public func callAsFunction(_ traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Traces.Item { .init(contract: contract, traceId: traceId) }
}
