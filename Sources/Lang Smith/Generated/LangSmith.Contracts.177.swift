public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Runs.Users {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Runs.Users {
    public var query: LangSmith.Path.V2.Runs.Users.Query { .init(contract: contract) }
}

extension LangSmith.Path.V2.Runs.Users.Query {
    public func callAsFunction(
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        cursor: String? = nil,
        filter: String? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        statsWaitMs: Int64? = nil,
        traceFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunsanalyticsQueryUsersResponse {
        try await self.contract.v2.runs.users.query(
            LangSmithContracts.API.V2.Runs.Users.Query.RequestValues.CallAsFunction(
                projectId: projectId,
                cursor: cursor,
                filter: filter,
                maxStartTime: maxStartTime,
                minStartTime: minStartTime,
                pageSize: pageSize,
                statsWaitMs: statsWaitMs,
                traceFilter: traceFilter
            )
        )
    }
}
