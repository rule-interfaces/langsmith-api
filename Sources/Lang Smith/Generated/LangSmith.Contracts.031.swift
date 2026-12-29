public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Dataset.Examples {
    public struct Metadata: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Dataset.Examples {
    public var metadata: LangSmith.Path.V1.Platform.Dataset.Examples.Metadata { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Platform.Dataset.Examples.Metadata {
    public func update(
        exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        operations: [LangSmith.ExamplesMetadataOperation]
    ) async throws(LangSmith.Failure) -> LangSmith.ExamplesBulkUpdateMetadataResponse {
        try await self.contract.v1.platform.datasets.examples.metadata.update(
            datasetId: self.datasetId,
            LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Request.Update(exampleIds: exampleIds, operations: operations)
        )
    }
}
