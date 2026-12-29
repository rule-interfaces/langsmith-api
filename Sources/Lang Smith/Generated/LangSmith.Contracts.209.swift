public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Traces {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Traces {
    public var query: LangSmith.Path.V2.Traces.Query { .init(contract: contract) }
}

extension LangSmith.Path.V2.Traces.Query {
    public func callAsFunction(
        aiSearch: String? = nil,
        cursor: String? = nil,
        maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        selects: [LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.Selects]? = nil,
        semFilter: String? = nil,
        traceFilter: String? = nil,
        traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTracesResponseBody {
        try await self.contract.v2.traces.query(
            LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                maxFeedbackModifiedAt: maxFeedbackModifiedAt,
                maxStartTime: maxStartTime,
                minFeedbackModifiedAt: minFeedbackModifiedAt,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectId: projectId,
                selects: selects,
                semFilter: semFilter,
                traceFilter: traceFilter,
                traceIds: traceIds,
                treeFilter: treeFilter
            )
        )
    }

    public func stream(
        aiSearch: String? = nil,
        cursor: String? = nil,
        maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        selects: [LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.Selects]? = nil,
        semFilter: String? = nil,
        traceFilter: String? = nil,
        traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.SharedSSEEvent, LangSmith.Failure> {
        try await self.contract.v2.traces.query.stream(
            LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                maxFeedbackModifiedAt: maxFeedbackModifiedAt,
                maxStartTime: maxStartTime,
                minFeedbackModifiedAt: minFeedbackModifiedAt,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectId: projectId,
                selects: selects,
                semFilter: semFilter,
                traceFilter: traceFilter,
                traceIds: traceIds,
                treeFilter: treeFilter
            )
        )
    }
}
