public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.AnnotationQueues.Item {
    public struct Queues: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.AnnotationQueues.Item {
    public var queues: LangSmith.Path.V1.AnnotationQueues.Item.Queues { .init(contract: contract, runId: runId) }
}

extension LangSmith.Path.V1.AnnotationQueues.Item.Queues {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueue] { try await self.contract.v1.annotationQueues.queues.list(runId: self.runId) }
}
