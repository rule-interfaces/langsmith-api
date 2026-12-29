public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Dataset {
    public struct Tags: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var tags: LangSmith.Path.V1.Dataset.Tags { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Tags {
    public func replace(asOf: LangSmithContracts2.V1.Datasets.Tags.Request.Replace.AsOf, tag: String) async throws(LangSmith.Failure) -> LangSmith.DatasetVersion {
        try await self.contract.v1.datasets.tags.replace(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Tags.Request.Replace(asOf: asOf, tag: tag))
    }
}
