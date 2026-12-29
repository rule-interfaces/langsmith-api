public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.AnnotationQueues {
    public struct AnnotationQueueRun: Sendable {
        package let contract: LangSmithContracts.API
        package let annotationQueueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.AnnotationQueues {
    public func annotationQueueRun(_ annotationQueueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.AnnotationQueues.AnnotationQueueRun {
        .init(contract: contract, annotationQueueRunId: annotationQueueRunId)
    }
}

extension LangSmith.Path.V1.AnnotationQueues.AnnotationQueueRun {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(status: String? = nil, overrideAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.status.create(
            annotationQueueRunId: self.annotationQueueRunId,
            LangSmithContracts2.V1.AnnotationQueues.Status.Request.Create(status: status, overrideAddedAt: overrideAddedAt)
        )
    }
}
