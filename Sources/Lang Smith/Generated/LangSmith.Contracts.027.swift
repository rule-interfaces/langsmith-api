public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Queue.Item.Reviews {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let itemId: String
        package let key: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Item.Reviews {
    public func callAsFunction(_ key: String) -> LangSmith.Path.V1.Platform.Queue.Item.Reviews.Item { .init(contract: contract, queueId: queueId, itemId: itemId, key: key) }
}

extension LangSmith.Path.V1.Platform.Queue.Item.Reviews.Item {
    public func replace(score: Double? = nil, value: String? = nil, values: [String]? = nil) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews {
        try await self.contract.v1.platform.annotationQueues.items.reviews.replace(
            queueId: self.queueId,
            itemId: self.itemId,
            key: self.key,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Request.Replace(score: score, value: value, values: values)
        )
    }
}
