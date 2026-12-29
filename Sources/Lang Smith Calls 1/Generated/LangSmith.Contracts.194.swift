public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Datasets {
    public struct Upload: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var upload: LangSmith.Path.V1.Datasets.Upload { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.Upload {
    public func callAsFunction(
        file: HTTP.Body.Multipart.File,
        inputKeys: [String],
        name: String? = nil,
        dataType: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType? = nil,
        outputKeys: [String]? = nil,
        metadataKeys: [String]? = nil,
        description: String? = nil,
        inputsSchemaDefinition: String? = nil,
        outputsSchemaDefinition: String? = nil,
        transformations: String? = nil,
        inputKeyMappings: String? = nil,
        outputKeyMappings: String? = nil,
        metadataKeyMappings: String? = nil,
        tagValueIds: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Dataset {
        try await self.contract.v1.datasets.upload(
            LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction(
                file: file,
                inputKeys: inputKeys,
                name: name,
                dataType: dataType,
                outputKeys: outputKeys,
                metadataKeys: metadataKeys,
                description: description,
                inputsSchemaDefinition: inputsSchemaDefinition,
                outputsSchemaDefinition: outputsSchemaDefinition,
                transformations: transformations,
                inputKeyMappings: inputKeyMappings,
                outputKeyMappings: outputKeyMappings,
                metadataKeyMappings: metadataKeyMappings,
                tagValueIds: tagValueIds
            )
        )
    }
}
