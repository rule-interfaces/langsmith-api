public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Queue.Runs {
    public struct QueueRun: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue.Runs {
    public func queueRun(_ queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Queue.Runs.QueueRun { .init(contract: contract, queueId: queueId, queueRunId: queueRunId) }
}

extension LangSmith.Path.V1.Queue.Runs.QueueRun {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> LangSmith.ResolvedAnnotationQueueRun {
        try await self.contract.v1.annotationQueues.runs.resolve.get(queueId: self.queueId, queueRunId: self.queueRunId)
    }
}
