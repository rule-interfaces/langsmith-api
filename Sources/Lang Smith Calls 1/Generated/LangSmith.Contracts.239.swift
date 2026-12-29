public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.AnnotationQueues {
    public struct Populate: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.AnnotationQueues {
    public var populate: LangSmith.Path.V1.AnnotationQueues.Populate { .init(contract: contract) }
}

extension LangSmith.Path.V1.AnnotationQueues.Populate {
    public func callAsFunction(
        queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        extendTraceRetention: Bool? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.populate(
            LangSmithContracts2.V1.AnnotationQueues.Populate.RequestValues.CallAsFunction(queueId: queueId, sessionIds: sessionIds, extendTraceRetention: extendTraceRetention)
        )
    }
}
