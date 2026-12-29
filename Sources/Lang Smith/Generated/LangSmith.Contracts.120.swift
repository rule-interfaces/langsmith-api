public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Queue.Runs {
    public struct ByKey: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue.Runs {
    public var byKey: LangSmith.Path.V1.Queue.Runs.ByKey { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.Runs.ByKey {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Request.CreateQuery,
        _ request: [LangSmith.AddRunToQueueByKeyRequest]
    ) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueRun] {
        try await self.contract.v1.annotationQueues.runs.byKey.create(queueId: self.queueId, query, request)
    }
}
