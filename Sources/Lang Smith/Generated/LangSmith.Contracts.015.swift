public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Queue {
    public struct Items: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue {
    public var items: LangSmith.Path.V1.Platform.Queue.Items { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Platform.Queue.Items {
    public func list(
        status: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Status,
        pageSize: Int64? = nil,
        cursor: String? = nil,
        itemType: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.ItemType? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        direction: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery.Direction? = nil,
        agreement: String? = nil,
        hasUnresolvedKeys: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesListAnnotationQueueItemsResponse {
        try await self.contract.v1.platform.annotationQueues.items.list(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.ListQuery(
                status: status,
                pageSize: pageSize,
                cursor: cursor,
                itemType: itemType,
                minStartTime: minStartTime,
                maxStartTime: maxStartTime,
                sourceRuleId: sourceRuleId,
                direction: direction,
                agreement: agreement,
                hasUnresolvedKeys: hasUnresolvedKeys
            )
        )
    }

    public func create(
        extendTraceRetention: Bool? = nil,
        items: [LangSmith.AnnotationqueuesAnnotationQueueItemInput]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAddAnnotationQueueItemsResponse {
        try await self.contract.v1.platform.annotationQueues.items.create(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.CreateQuery(extendTraceRetention: extendTraceRetention),
            LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Request.Create(items: items)
        )
    }
}
