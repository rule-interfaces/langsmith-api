public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Datasets {
    public struct StudioExperiment: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var studioExperiment: LangSmith.Path.V1.Datasets.StudioExperiment { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.StudioExperiment {
    public func create(
        projectName: String,
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        evaluatorRules: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        metadata: JSON? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.datasets.studioExperiment.create(
            LangSmithContracts2.V1.Datasets.StudioExperiment.Request.Create(projectName: projectName, datasetId: datasetId, evaluatorRules: evaluatorRules, metadata: metadata)
        )
    }
}
