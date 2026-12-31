public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Queue.Runs {
    public struct Resolve: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue.Runs {
    public var resolve: LangSmith.Path.V1.Queue.Runs.Resolve { .init(contract: contract, queueId: queueId) }
}
