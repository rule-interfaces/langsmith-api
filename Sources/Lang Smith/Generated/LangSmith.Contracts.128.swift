public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Queue {
    public struct RunStep: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue {
    public func run(_ queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Queue.RunStep { .init(contract: contract, queueId: queueId, queueRunId: queueRunId) }
}

extension LangSmith.Path.V1.Queue.RunStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.runs.update(
            queueId: self.queueId,
            queueRunId: self.queueRunId,
            LangSmithContracts2.V1.AnnotationQueues.Runs.Request.Update(lastReviewedTime: lastReviewedTime, addedAt: addedAt)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.annotationQueues.runs.deleteQueueRunId(queueId: self.queueId, queueRunId: self.queueRunId) }
}
