public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Queue.Items {
    public struct Count: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Items {
    public var count: LangSmith.Path.V1.Platform.Queue.Items.Count { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Platform.Queue.Items.Count {
    public func get(
        status: String,
        startTime: String? = nil,
        endTime: String? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        agreement: String? = nil,
        hasUnresolvedKeys: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemCountResponse {
        try await self.contract.v1.platform.annotationQueues.items.count.get(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Request.GetQuery(
                status: status,
                startTime: startTime,
                endTime: endTime,
                minStartTime: minStartTime,
                maxStartTime: maxStartTime,
                sourceRuleId: sourceRuleId,
                agreement: agreement,
                hasUnresolvedKeys: hasUnresolvedKeys
            )
        )
    }
}
