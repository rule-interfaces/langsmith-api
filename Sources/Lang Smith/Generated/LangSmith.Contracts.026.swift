public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Queue.Item {
    public struct Reviews: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let itemId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Item {
    public var reviews: LangSmith.Path.V1.Platform.Queue.Item.Reviews { .init(contract: contract, queueId: queueId, itemId: itemId) }
}

extension LangSmith.Path.V1.Platform.Queue.Item.Reviews {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemReviews {
        try await self.contract.v1.platform.annotationQueues.items.reviews.get(queueId: self.queueId, itemId: self.itemId)
    }
}
