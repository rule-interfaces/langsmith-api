public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Dataset {
    public struct Example: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Dataset {
    public func example(_ exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Dataset.Example { .init(contract: contract, datasetId: datasetId, exampleId: exampleId) }
}

extension LangSmith.Path.V1.Platform.Dataset.Example {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.datasets.examples.deleteExampleId(datasetId: self.datasetId, exampleId: self.exampleId) }
}
