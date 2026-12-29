public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Dataset {
    public struct Share: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var share: LangSmith.Path.V1.Dataset.Share { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Share {
    public func get() async throws(LangSmith.Failure) -> LangSmith.DatasetShare? { try await self.contract.v1.datasets.share.get(datasetId: self.datasetId) }

    public func replace(shareProjects: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.DatasetShare {
        try await self.contract.v1.datasets.share.replace(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Share.Request.ReplaceQuery(shareProjects: shareProjects))
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.datasets.share.delete(datasetId: self.datasetId) }
}
