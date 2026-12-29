public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Queue {
    public struct Index: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let index: Int64
    }
}

extension LangSmith.Path.V1.Queue {
    public func index(_ index: Int64) -> LangSmith.Path.V1.Queue.Index { .init(contract: contract, queueId: queueId, index: index) }
}

extension LangSmith.Path.V1.Queue.Index {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(includeExtra: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.RunWithAnnotationQueueInfo {
        try await self.contract.v1.annotationQueues.run.get(queueId: self.queueId, index: self.index, LangSmithContracts2.V1.AnnotationQueues.Run.Request.GetQuery(includeExtra: includeExtra))
    }
}
