public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Examples {
    public struct UploadStep: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Examples {
    public func upload(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Examples.UploadStep { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Examples.UploadStep {
    public func create(file: HTTP.Body.Multipart.File, inputKeys: [String], outputKeys: [String]? = nil, metadataKeys: [String]? = nil) async throws(LangSmith.Failure) -> [LangSmith.Example] {
        try await self.contract.v1.examples.upload.create(
            datasetId: self.datasetId,
            LangSmithContracts2.V1.Examples.Upload.Request.Create(file: file, inputKeys: inputKeys, outputKeys: outputKeys, metadataKeys: metadataKeys)
        )
    }
}
