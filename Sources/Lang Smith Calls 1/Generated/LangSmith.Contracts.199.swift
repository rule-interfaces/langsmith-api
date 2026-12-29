public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Datasets {
    public struct ComparativeExperiment: Sendable {
        package let contract: LangSmithContracts.API
        package let comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Datasets {
    public func comparativeExperiment(_ comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Datasets.ComparativeExperiment {
        .init(contract: contract, comparativeExperimentId: comparativeExperimentId)
    }
}

extension LangSmith.Path.V1.Datasets.ComparativeExperiment {
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.datasets.comparative.delete(comparativeExperimentId: self.comparativeExperimentId) }
}
