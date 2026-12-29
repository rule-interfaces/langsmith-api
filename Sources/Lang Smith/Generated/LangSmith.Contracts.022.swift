public import Coder
public import IETF_RFC_3339
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Queue {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let itemId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue {
    public func item(_ itemId: String) -> LangSmith.Path.V1.Platform.Queue.Item { .init(contract: contract, queueId: queueId, itemId: itemId) }
}

extension LangSmith.Path.V1.Platform.Queue.Item {
    public func update(
        addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItem {
        try await self.contract.v1.platform.annotationQueues.items.update(
            queueId: self.queueId,
            itemId: self.itemId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Update(addedAt: addedAt, lastReviewedTime: lastReviewedTime)
        )
    }
}
