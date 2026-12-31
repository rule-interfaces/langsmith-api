public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken.Datasets.Runs {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Runs {
    public var query: LangSmith.Path.V1.ShareToken.Datasets.Runs.Query { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Runs.Query {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        runType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.RunType? = nil,
        session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        referenceExample: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        executionOrder: Int64? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Bool? = nil,
        query: String? = nil,
        filter: String? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil,
        isRoot: Bool? = nil,
        dataSourceType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.DataSourceType? = nil,
        skipPagination: Bool? = nil,
        searchFilter: String? = nil,
        useExperimentalSearch: Bool? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        select: [LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Select]? = nil,
        order: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Order? = nil,
        skipPrevCursor: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListPublicDatasetRunsResponse {
        try await self.contract.v1.`public`.datasets.runs.query(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction(
                id: id,
                trace: trace,
                parentRun: parentRun,
                runType: runType,
                session: session,
                referenceExample: referenceExample,
                executionOrder: executionOrder,
                startTime: startTime,
                endTime: endTime,
                error: error,
                query: query,
                filter: filter,
                traceFilter: traceFilter,
                treeFilter: treeFilter,
                isRoot: isRoot,
                dataSourceType: dataSourceType,
                skipPagination: skipPagination,
                searchFilter: searchFilter,
                useExperimentalSearch: useExperimentalSearch,
                cursor: cursor,
                limit: limit,
                select: select,
                order: order,
                skipPrevCursor: skipPrevCursor
            )
        )
    }
}
