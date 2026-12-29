public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.AnnotationQueues {
    public struct QueueItem: Sendable {
        package let contract: LangSmithContracts.API
        package let queueItemId: String
    }
}

extension LangSmith.Path.V1.Platform.AnnotationQueues {
    public func queueItem(_ queueItemId: String) -> LangSmith.Path.V1.Platform.AnnotationQueues.QueueItem { .init(contract: contract, queueItemId: queueItemId) }
}

extension LangSmith.Path.V1.Platform.AnnotationQueues.QueueItem {
    public func status(
        overrideAddedAt: String? = nil,
        status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status.StatusValue? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesCreateAnnotationQueueItemStatusResponse {
        try await self.contract.v1.platform.annotationQueues.items.status(
            queueItemId: self.queueItemId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Status(overrideAddedAt: overrideAddedAt, status: status)
        )
    }
}
