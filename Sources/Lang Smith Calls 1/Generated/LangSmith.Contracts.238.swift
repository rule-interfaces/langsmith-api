public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct AnnotationQueues: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var annotationQueues: LangSmith.Path.V1.AnnotationQueues { .init(contract: contract) }
}

extension LangSmith.Path.V1.AnnotationQueues {
    public func list(
        ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        queueType: LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery.QueueType? = nil,
        assignedToMe: Bool? = nil,
        sortBy: String? = nil,
        sortByDesc: Bool? = nil,
        includeRubricKeys: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueWithSize] {
        try await self.contract.v1.annotationQueues.list(
            LangSmithContracts2.V1.AnnotationQueues.Request.ListQuery(
                ids: ids,
                name: name,
                nameContains: nameContains,
                offset: offset,
                limit: limit,
                tagValueId: tagValueId,
                datasetId: datasetId,
                queueType: queueType,
                assignedToMe: assignedToMe,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                includeRubricKeys: includeRubricKeys
            )
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        numReviewersPerItem: Int64? = nil,
        enableReservations: Bool? = nil,
        reservationMinutes: Int64? = nil,
        reviewerAccessMode: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        defaultDataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        rubricItems: [LangSmith.AnnotationQueueRubricItem]? = nil,
        rubricInstructions: String? = nil,
        sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        metadata: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueue {
        try await self.contract.v1.annotationQueues.create(
            LangSmithContracts2.V1.AnnotationQueues.Request.Create(
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                numReviewersPerItem: numReviewersPerItem,
                enableReservations: enableReservations,
                reservationMinutes: reservationMinutes,
                reviewerAccessMode: reviewerAccessMode,
                id: id,
                defaultDataset: defaultDataset,
                rubricItems: rubricItems,
                rubricInstructions: rubricInstructions,
                sessionIds: sessionIds,
                metadata: metadata
            )
        )
    }

    public func delete(queueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.annotationQueues.delete(LangSmithContracts2.V1.AnnotationQueues.Request.DeleteQuery(queueIds: queueIds))
    }
}
