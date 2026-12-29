public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Dataset {
    public struct Version: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var version: LangSmith.Path.V1.Dataset.Version { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Version {
    public func get(asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, tag: String? = nil) async throws(LangSmith.Failure) -> LangSmith.DatasetVersion {
        try await self.contract.v1.datasets.version.get(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Version.Request.GetQuery(asOf: asOf, tag: tag))
    }
}
