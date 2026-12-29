public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Datasets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var datasets: LangSmith.Path.V1.Datasets { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets {
    public func list(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        dataType: LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        metadata: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortBy: LangSmithContracts2.V1.Datasets.Request.ListQuery.SortBy? = nil,
        sortByDesc: Bool? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludeCorrectionsDatasets: Bool? = nil,
        exclude: [String]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Dataset] {
        try await self.contract.v1.datasets.list(
            LangSmithContracts2.V1.Datasets.Request.ListQuery(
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
                excludeCorrectionsDatasets: excludeCorrectionsDatasets,
                exclude: exclude
            )
        )
    }

    public func create(
        name: String,
        tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        inputsSchemaDefinition: JSON? = nil,
        outputsSchemaDefinition: JSON? = nil,
        externallyManaged: Bool? = nil,
        transformations: [LangSmith.DatasetTransformation]? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        extra: JSON? = nil,
        dataType: LangSmithContracts2.V1.Datasets.Request.Create.DataType? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Dataset {
        try await self.contract.v1.datasets.create(
            LangSmithContracts2.V1.Datasets.Request.Create(
                name: name,
                tagValueIds: tagValueIds,
                description: description,
                createdAt: createdAt,
                inputsSchemaDefinition: inputsSchemaDefinition,
                outputsSchemaDefinition: outputsSchemaDefinition,
                externallyManaged: externallyManaged,
                transformations: transformations,
                id: id,
                extra: extra,
                dataType: dataType
            )
        )
    }

    public func delete(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.datasets.delete(LangSmithContracts2.V1.Datasets.Request.DeleteQuery(datasetIds: datasetIds))
    }
}
