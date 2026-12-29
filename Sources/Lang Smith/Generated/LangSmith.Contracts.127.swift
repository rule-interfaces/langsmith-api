public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Queue {
    public struct Size: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue {
    public var size: LangSmith.Path.V1.Queue.Size { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.Size {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(status: LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery.Status? = nil) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueSize {
        try await self.contract.v1.annotationQueues.size.get(queueId: self.queueId, LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery(status: status))
    }
}
