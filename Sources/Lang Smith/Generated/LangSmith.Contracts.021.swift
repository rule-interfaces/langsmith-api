public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Queue {
    public struct Reviewers: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue {
    public var reviewers: LangSmith.Path.V1.Platform.Queue.Reviewers { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Platform.Queue.Reviewers {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesListReviewersResponse {
        try await self.contract.v1.platform.annotationQueues.reviewers.list(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(identityId: String, shouldRedistribute: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAddReviewerResponse {
        try await self.contract.v1.platform.annotationQueues.reviewers.create(
            queueId: self.queueId,
            LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.Create(identityId: identityId, shouldRedistribute: shouldRedistribute)
        )
    }
}
