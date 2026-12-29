public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V2.Datasets {
    public struct ShareToken: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: String
    }
}

extension LangSmith.Path.V2.Datasets {
    public func shareToken(_ shareToken: String) -> LangSmith.Path.V2.Datasets.ShareToken { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.Datasets.ShareToken {
    public func experimentRuns(
        comparativeExperimentId: String? = nil,
        cursor: String? = nil,
        exampleFilter: LangSmith.DatasetsExampleFilter? = nil,
        exampleIds: [String]? = nil,
        experimentIds: [String]? = nil,
        filters: [String: [String]]? = nil,
        pageSize: Int64? = nil,
        selects: [LangSmithContracts.API.V2.Datasets.Public.Request.ExperimentRuns.Selects]? = nil,
        sort: LangSmith.DatasetsV2DatasetsExperimentRunsSort? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetsV2DatasetsExperimentRunsResponseBody {
        try await self.contract.v2.datasets.`public`.experimentRuns(
            shareToken: self.shareToken,
            LangSmithContracts.API.V2.Datasets.Public.Request.ExperimentRuns(
                comparativeExperimentId: comparativeExperimentId,
                cursor: cursor,
                exampleFilter: exampleFilter,
                exampleIds: exampleIds,
                experimentIds: experimentIds,
                filters: filters,
                pageSize: pageSize,
                selects: selects,
                sort: sort
            )
        )
    }
}
