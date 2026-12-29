public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Datasets {
    public struct Stream: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var stream: LangSmith.Path.V1.Datasets.Stream { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.Stream {
    public func get(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        dataType: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        metadata: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortBy: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.SortBy? = nil,
        sortByDesc: Bool? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludeCorrectionsDatasets: Bool? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.datasets.stream.get(
            LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery(
                id: id,
                dataType: dataType,
                name: name,
                nameContains: nameContains,
                metadata: metadata,
                offset: offset,
                limit: limit,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                tagValueId: tagValueId,
                excludeCorrectionsDatasets: excludeCorrectionsDatasets
            )
        )
    }
}
