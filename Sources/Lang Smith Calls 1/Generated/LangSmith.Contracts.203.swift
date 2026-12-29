public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Runs.Rules {
    public struct TrajectoryModels: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Rules {
    public var trajectoryModels: LangSmith.Path.V1.Runs.Rules.TrajectoryModels { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Rules.TrajectoryModels {
    public func create(
        displayName: String,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        questions: [String: LangSmith.DecisionModelQuestion],
        samplingRate: Double? = nil,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunRules {
        try await self.contract.v1.runs.rules.trajectoryModels.create(
            LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Request.Create(displayName: displayName, sessionId: sessionId, questions: questions, samplingRate: samplingRate, filter: filter)
        )
    }
}
