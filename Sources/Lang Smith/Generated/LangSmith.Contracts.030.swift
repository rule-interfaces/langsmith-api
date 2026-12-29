public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Dataset {
    public struct Examples: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Dataset {
    public var examples: LangSmith.Path.V1.Platform.Dataset.Examples { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Platform.Dataset.Examples {
    public func create(
        exampleId: [String: HTTP.Body.Multipart.File],
        exampleIdInputs: [String: HTTP.Body.Multipart.File],
        exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
        exampleIdAttachmentsName: [String: HTTP.Body.Multipart.File] = [:]
    ) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesCreatedResponse {
        try await self.contract.v1.platform.datasets.examples.create(
            datasetId: self.datasetId,
            LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create(
                exampleId: exampleId,
                exampleIdInputs: exampleIdInputs,
                exampleIdOutputs: exampleIdOutputs,
                exampleIdAttachmentsName: exampleIdAttachmentsName
            )
        )
    }

    public func update(
        exampleId: [String: HTTP.Body.Multipart.File],
        exampleIdInputs: [String: HTTP.Body.Multipart.File] = [:],
        exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
        exampleIdAttachmentsOperations: [String: HTTP.Body.Multipart.File] = [:],
        exampleIdAttachmentName: [String: HTTP.Body.Multipart.File] = [:]
    ) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesUpdatedResponse {
        try await self.contract.v1.platform.datasets.examples.update(
            datasetId: self.datasetId,
            LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update(
                exampleId: exampleId,
                exampleIdInputs: exampleIdInputs,
                exampleIdOutputs: exampleIdOutputs,
                exampleIdAttachmentsOperations: exampleIdAttachmentsOperations,
                exampleIdAttachmentName: exampleIdAttachmentName
            )
        )
    }
}
