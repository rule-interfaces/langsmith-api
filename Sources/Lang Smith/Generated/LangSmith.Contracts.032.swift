public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Dataset {
    public struct ExperimentViewOverrides: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Dataset {
    public var experimentViewOverrides: LangSmith.Path.V1.Platform.Dataset.ExperimentViewOverrides { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Platform.Dataset.ExperimentViewOverrides {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.ExperimentViewOverridesExperimentViewOverride] {
        try await self.contract.v1.platform.datasets.experimentViewOverrides.list(datasetId: self.datasetId)
    }

    public func create(columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]) async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride {
        try await self.contract.v1.platform.datasets.experimentViewOverrides.create(
            datasetId: self.datasetId,
            LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Create(columnOverrides: columnOverrides)
        )
    }
}
