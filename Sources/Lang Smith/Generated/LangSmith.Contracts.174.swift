public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Runs {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Runs {
    public var query: LangSmith.Path.V2.Runs.Query { .init(contract: contract) }
}

extension LangSmith.Path.V2.Runs.Query {
    public func callAsFunction(
        aiSearch: String? = nil,
        cursor: String? = nil,
        filter: String? = nil,
        hasError: Bool? = nil,
        ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeSubtreeUsage: Bool? = nil,
        isRoot: Bool? = nil,
        maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        referenceExamples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        runType: LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction.RunType? = nil,
        selects: [LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction.Selects]? = nil,
        semFilter: String? = nil,
        traceFilter: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryRunsResponseBody {
        try await self.contract.v2.runs.query(
            LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                filter: filter,
                hasError: hasError,
                ids: ids,
                includeSubtreeUsage: includeSubtreeUsage,
                isRoot: isRoot,
                maxFeedbackModifiedAt: maxFeedbackModifiedAt,
                maxStartTime: maxStartTime,
                minFeedbackModifiedAt: minFeedbackModifiedAt,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectIds: projectIds,
                referenceDatasetId: referenceDatasetId,
                referenceExamples: referenceExamples,
                runType: runType,
                selects: selects,
                semFilter: semFilter,
                traceFilter: traceFilter,
                traceId: traceId,
                treeFilter: treeFilter
            )
        )
    }

    public func stream(
        aiSearch: String? = nil,
        cursor: String? = nil,
        filter: String? = nil,
        hasError: Bool? = nil,
        ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeSubtreeUsage: Bool? = nil,
        isRoot: Bool? = nil,
        maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        referenceExamples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        runType: LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction.RunType? = nil,
        selects: [LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction.Selects]? = nil,
        semFilter: String? = nil,
        traceFilter: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.SharedSSEEvent, LangSmith.Failure> {
        try await self.contract.v2.runs.query.stream(
            LangSmithContracts.API.V2.Runs.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                filter: filter,
                hasError: hasError,
                ids: ids,
                includeSubtreeUsage: includeSubtreeUsage,
                isRoot: isRoot,
                maxFeedbackModifiedAt: maxFeedbackModifiedAt,
                maxStartTime: maxStartTime,
                minFeedbackModifiedAt: minFeedbackModifiedAt,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectIds: projectIds,
                referenceDatasetId: referenceDatasetId,
                referenceExamples: referenceExamples,
                runType: runType,
                selects: selects,
                semFilter: semFilter,
                traceFilter: traceFilter,
                traceId: traceId,
                treeFilter: treeFilter
            )
        )
    }
}
