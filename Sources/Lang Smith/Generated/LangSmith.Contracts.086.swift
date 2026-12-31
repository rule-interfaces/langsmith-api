public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Dataset: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func dataset(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset {
    public func get() async throws(LangSmith.Failure) -> LangSmith.Dataset { try await self.contract.v1.datasets.get(datasetId: self.datasetId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        inputsSchemaDefinition: JSON? = nil,
        outputsSchemaDefinition: JSON? = nil,
        patchExamples: [String: LangSmith.ExampleUpdate]? = nil,
        transformations: [LangSmith.DatasetTransformation]? = nil,
        metadata: JSON? = nil,
        baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetForUpdate {
        try await self.contract.v1.datasets.update(
            datasetId: self.datasetId,
            LangSmithContracts2.V1.Datasets.Request.Update(
                name: name,
                description: description,
                inputsSchemaDefinition: inputsSchemaDefinition,
                outputsSchemaDefinition: outputsSchemaDefinition,
                patchExamples: patchExamples,
                transformations: transformations,
                metadata: metadata,
                baselineExperimentId: baselineExperimentId
            )
        ).body
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.datasets.delete(datasetId: self.datasetId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func runs(
        sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        format: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        preview: Bool? = nil,
        comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sortParams: LangSmith.SortParamsForRunsComparisonView? = nil,
        filters: [String: [String]]? = nil,
        exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeAnnotatorDetail: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.ExampleWithRunsCH]? {
        try await self.contract.v1.datasets.runs(
            datasetId: self.datasetId,
            LangSmithContracts2.V1.Datasets.Request.RunsQuery(format: format),
            LangSmithContracts2.V1.Datasets.Request.Runs(
                sessionIds: sessionIds,
                offset: offset,
                limit: limit,
                preview: preview,
                comparativeExperimentId: comparativeExperimentId,
                sortParams: sortParams,
                filters: filters,
                exampleIds: exampleIds,
                includeAnnotatorDetail: includeAnnotatorDetail
            )
        )
    }

    public func generate(numExamples: Int64, exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.datasets.generate(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Request.Generate(numExamples: numExamples, exampleIds: exampleIds))
    }

    public func updateReply(
        name: String? = nil,
        description: String? = nil,
        inputsSchemaDefinition: JSON? = nil,
        outputsSchemaDefinition: JSON? = nil,
        patchExamples: [String: LangSmith.ExampleUpdate]? = nil,
        transformations: [LangSmith.DatasetTransformation]? = nil,
        metadata: JSON? = nil,
        baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders, LangSmith.DatasetForUpdate> {
        try await self.contract.v1.datasets.update(
            datasetId: self.datasetId,
            LangSmithContracts2.V1.Datasets.Request.Update(
                name: name,
                description: description,
                inputsSchemaDefinition: inputsSchemaDefinition,
                outputsSchemaDefinition: outputsSchemaDefinition,
                patchExamples: patchExamples,
                transformations: transformations,
                metadata: metadata,
                baselineExperimentId: baselineExperimentId
            )
        )
    }
}
