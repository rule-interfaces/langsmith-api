public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2 {
    public struct Datasets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var datasets: LangSmith.Path.V2.Datasets { .init(contract: contract) }
}

extension LangSmith.Path.V2.Datasets {
    public func list(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        dataType: [LangSmithContracts.API.V2.Datasets.Request.ListQuery.DataType]? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        metadata: String? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludeCorrectionsDatasets: Bool? = nil,
        exclude: [String]? = nil,
        sortBy: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortOrder? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetsListDatasetsV2Response {
        try await self.contract.v2.datasets.list(
            LangSmithContracts.API.V2.Datasets.Request.ListQuery(
                id: id,
                dataType: dataType,
                name: name,
                nameContains: nameContains,
                metadata: metadata,
                tagValueId: tagValueId,
                excludeCorrectionsDatasets: excludeCorrectionsDatasets,
                exclude: exclude,
                sortBy: sortBy,
                sortOrder: sortOrder,
                pageSize: pageSize,
                cursor: cursor
            )
        )
    }
}
