public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Dataset {
    public struct Versions: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: String
    }
}

extension LangSmith.Path.V2.Dataset {
    public var versions: LangSmith.Path.V2.Dataset.Versions { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V2.Dataset.Versions {
    public func list(
        search: String? = nil,
        exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetsListDatasetVersionsV2Response {
        try await self.contract.v2.datasets.versions.list(
            datasetId: self.datasetId,
            LangSmithContracts.API.V2.Datasets.Versions.Request.ListQuery(search: search, exampleId: exampleId, pageSize: pageSize, cursor: cursor)
        )
    }
}
