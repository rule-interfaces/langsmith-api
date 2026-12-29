public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Experiment: Sendable {
        package let contract: LangSmithContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs {
    public func experiment(_ experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Runs.Experiment { .init(contract: contract, experimentId: experimentId) }
}

extension LangSmith.Path.V1.Runs.Experiment {
    public func evaluate(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.runs.experiments.evaluate(experimentId: self.experimentId, LangSmithContracts2.V1.Runs.Experiments.Request.Evaluate(ruleId: ruleId))
    }
}
