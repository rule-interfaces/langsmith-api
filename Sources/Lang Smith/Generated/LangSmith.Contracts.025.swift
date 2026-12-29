public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Queue.Item {
    public struct Placement: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let itemId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Item {
    public var placement: LangSmith.Path.V1.Platform.Queue.Item.Placement { .init(contract: contract, queueId: queueId, itemId: itemId) }
}

extension LangSmith.Path.V1.Platform.Queue.Item.Placement {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemPlacementResponse {
        try await self.contract.v1.platform.annotationQueues.items.placement.get(queueId: self.queueId, itemId: self.itemId)
    }
}
