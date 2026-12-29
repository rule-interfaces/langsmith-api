public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session.Job {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Job {
    public var runs: LangSmith.Path.V1.Session.Job.Runs { .init(contract: contract, sessionId: sessionId, jobId: jobId) }
}

extension LangSmith.Path.V1.Session.Job.Runs {
    public func get(
        clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        attributeSortKey: String? = nil,
        attributeSortOrder: LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery.AttributeSortOrder? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FetchClusteringJobRunsResult {
        try await self.contract.v1.sessions.insights.runs.get(
            sessionId: self.sessionId,
            jobId: self.jobId,
            LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery(
                clusterId: clusterId,
                limit: limit,
                offset: offset,
                attributeSortKey: attributeSortKey,
                attributeSortOrder: attributeSortOrder
            )
        )
    }
}
