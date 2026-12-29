public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Query {
    public struct Validate: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Query {
    public var validate: LangSmith.Path.V1.Runs.Query.Validate { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Query.Validate {
    public func callAsFunction(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        runType: LangSmithContracts2.V1.Runs.Query.Validate.RequestValues.CallAsFunction.RunType? = nil,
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
        dataSourceType: LangSmithContracts2.V1.Runs.Query.Validate.RequestValues.CallAsFunction.DataSourceType? = nil,
        skipPagination: Bool? = nil,
        searchFilter: String? = nil,
        useExperimentalSearch: Bool? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        select: [LangSmithContracts2.V1.Runs.Query.Validate.RequestValues.CallAsFunction.Select]? = nil,
        order: LangSmithContracts2.V1.Runs.Query.Validate.RequestValues.CallAsFunction.Order? = nil,
        skipPrevCursor: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunsQueryValidationResponse {
        try await self.contract.v1.runs.query.validate(
            LangSmithContracts2.V1.Runs.Query.Validate.RequestValues.CallAsFunction(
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
