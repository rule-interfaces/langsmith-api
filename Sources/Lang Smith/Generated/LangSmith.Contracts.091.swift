public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Dataset.Versions {
    public struct Diff: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset.Versions {
    public var diff: LangSmith.Path.V1.Dataset.Versions.Diff { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Versions.Diff {
    public func get(
        fromVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.FromVersion,
        toVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.ToVersion
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetDiffInfo {
        try await self.contract.v1.datasets.versions.diff.get(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery(fromVersion: fromVersion, toVersion: toVersion))
    }
}
