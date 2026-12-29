public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Queue {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Queue {
    public var runs: LangSmith.Path.V1.Queue.Runs { .init(contract: contract, queueId: queueId) }
}

extension LangSmith.Path.V1.Queue.Runs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        archived: Bool? = nil,
        includeStats: Bool? = nil,
        status: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery.Status? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.RunWithAnnotationQueueInfo] {
        try await self.contract.v1.annotationQueues.runs.list(
            queueId: self.queueId,
            LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery(offset: offset, limit: limit, archived: archived, includeStats: includeStats, status: status)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateQuery,
        _ request: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateBody
    ) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueRun] {
        try await self.contract.v1.annotationQueues.runs.create(queueId: self.queueId, query, request)
    }
}
