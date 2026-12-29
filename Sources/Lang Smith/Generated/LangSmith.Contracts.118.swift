public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Queue: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func queue(_ queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Queue { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueWithRubric { try await self.contract.v1.annotationQueues.get(queueId: self.queueId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        numReviewersPerItem: Int64? = nil,
        enableReservations: Bool? = nil,
        reservationMinutes: Int64? = nil,
        rubricItems: [LangSmith.AnnotationQueueRubricItem]? = nil,
        rubricInstructions: String? = nil,
        metadata: JSON? = nil,
        reviewerAccessMode: LangSmithContracts2.V1.AnnotationQueues.Request.Update.ReviewerAccessMode? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.update(
            queueId: self.queueId,
            LangSmithContracts2.V1.AnnotationQueues.Request.Update(
                name: name,
                description: description,
                defaultDataset: defaultDataset,
                numReviewersPerItem: numReviewersPerItem,
                enableReservations: enableReservations,
                reservationMinutes: reservationMinutes,
                rubricItems: rubricItems,
                rubricInstructions: rubricInstructions,
                metadata: metadata,
                reviewerAccessMode: reviewerAccessMode
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.annotationQueues.delete(queueId: self.queueId) }

    public func export(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeAnnotatorDetail: Bool? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.export(
            queueId: self.queueId,
            LangSmithContracts2.V1.AnnotationQueues.Request.Export(startTime: startTime, endTime: endTime, includeAnnotatorDetail: includeAnnotatorDetail)
        )
    }
}
