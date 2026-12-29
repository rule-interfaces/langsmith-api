public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Queue.Runs {
    public struct Delete: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue.Runs {
    public var delete: LangSmith.Path.V1.Queue.Runs.Delete { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.Runs.Delete {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        deleteAll: Bool? = nil,
        runIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludeRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.runs.delete(
            queueId: self.queueId,
            LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.RequestValues.CallAsFunction(deleteAll: deleteAll, runIds: runIds, excludeRunIds: excludeRunIds)
        )
    }
}
