public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Traces.Item {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Traces.Item {
    public var runs: LangSmith.Path.V2.Traces.Item.Runs { .init(contract: contract, traceId: traceId) }
}

extension LangSmith.Path.V2.Traces.Item.Runs {
    public func list(
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        cursor: String? = nil,
        filter: String? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        selects: [LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery.Selects]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTraceResponseBody {
        try await self.contract.v2.traces.runs.list(
            traceId: self.traceId,
            LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery(
                projectId: projectId,
                cursor: cursor,
                filter: filter,
                maxStartTime: maxStartTime,
                minStartTime: minStartTime,
                pageSize: pageSize,
                selects: selects
            )
        )
    }
}
