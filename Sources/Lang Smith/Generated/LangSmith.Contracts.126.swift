public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Queue {
    public struct TotalArchived: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue {
    public var totalArchived: LangSmith.Path.V1.Queue.TotalArchived { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.TotalArchived {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueSize {
        try await self.contract.v1.annotationQueues.totalArchived.get(
            queueId: self.queueId,
            LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Request.GetQuery(startTime: startTime, endTime: endTime)
        )
    }
}
