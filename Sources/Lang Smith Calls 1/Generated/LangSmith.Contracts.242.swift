public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmith.Path.V1.AnnotationQueues {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.AnnotationQueues {
    public func callAsFunction(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.AnnotationQueues.Item { .init(contract: contract, runId: runId) }
}
