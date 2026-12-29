public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Dataset {
    public struct ExperimentViewOverride: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Dataset {
    public func experimentViewOverride(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Dataset.ExperimentViewOverride {
        .init(contract: contract, datasetId: datasetId, id: id)
    }
}

extension LangSmith.Path.V1.Platform.Dataset.ExperimentViewOverride {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride {
        try await self.contract.v1.platform.datasets.experimentViewOverrides.get(datasetId: self.datasetId, id: self.id)
    }

    public func update(columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]) async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride {
        try await self.contract.v1.platform.datasets.experimentViewOverrides.update(
            datasetId: self.datasetId,
            id: self.id,
            LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Update(columnOverrides: columnOverrides)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.datasets.experimentViewOverrides.delete(datasetId: self.datasetId, id: self.id) }
}
