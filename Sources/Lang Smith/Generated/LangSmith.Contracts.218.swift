public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V2 {
    public struct Dataset: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: String
    }
}

extension LangSmith.Path.V2 {
    public func dataset(_ datasetId: String) -> LangSmith.Path.V2.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V2.Dataset {
    public func experimentRuns(
        comparativeExperimentId: String? = nil,
        cursor: String? = nil,
        exampleFilter: LangSmith.DatasetsExampleFilter? = nil,
        exampleIds: [String]? = nil,
        experimentIds: [String]? = nil,
        filters: [String: [String]]? = nil,
        pageSize: Int64? = nil,
        selects: [LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns.Selects]? = nil,
        sort: LangSmith.DatasetsV2DatasetsExperimentRunsSort? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetsV2DatasetsExperimentRunsResponseBody {
        try await self.contract.v2.datasets.experimentRuns(
            datasetId: self.datasetId,
            LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns(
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
