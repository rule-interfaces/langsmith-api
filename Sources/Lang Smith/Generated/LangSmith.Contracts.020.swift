public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Queue.Items {
    public struct Delete: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Items {
    public var delete: LangSmith.Path.V1.Platform.Queue.Items.Delete { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Platform.Queue.Items.Delete {
    public func callAsFunction(itemIds: [String]? = nil, runIds: [String]? = nil) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.platform.annotationQueues.items.delete(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.RequestValues.CallAsFunction(itemIds: itemIds, runIds: runIds)
        )
    }
}
