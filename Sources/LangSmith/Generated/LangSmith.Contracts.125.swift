public import Coder
public import IETF_RFC_9562
public import LangSmith_Calls_1
import LangSmith_Contracts_2
public import LangSmith_Types
public import LangSmith_Types_1

extension LangSmith.Path.V1.Queue {
    public struct TotalSize: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue {
    public var totalSize: LangSmith.Path.V1.Queue.TotalSize { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.TotalSize {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueSize { try await self.contract.v1.annotationQueues.totalSize.get(queueId: self.queueId) }
}
