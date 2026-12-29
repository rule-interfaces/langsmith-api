public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct Evaluator: Sendable {
        package let contract: LangSmithContracts.API
        package let evaluatorId: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func evaluator(_ evaluatorId: String) -> LangSmith.Path.V1.Platform.Evaluator { .init(contract: contract, evaluatorId: evaluatorId) }
}

extension LangSmith.Path.V1.Platform.Evaluator {
    public func get() async throws(LangSmith.Failure) -> LangSmith.EvaluatorsEvaluator { try await self.contract.v1.platform.evaluators.get(evaluatorId: self.evaluatorId) }

    public func update(
        codeEvaluator: LangSmith.EvaluatorsUpdateCodeEvaluatorRequest? = nil,
        llmEvaluator: LangSmith.EvaluatorsUpdateLLMEvaluatorRequest? = nil,
        metadata: JSON? = nil,
        name: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsUpdateEvaluatorResponse {
        try await self.contract.v1.platform.evaluators.update(
            evaluatorId: self.evaluatorId,
            LangSmithContracts4.V1.Platform.Evaluators.Request.Update(codeEvaluator: codeEvaluator, llmEvaluator: llmEvaluator, metadata: metadata, name: name)
        )
    }

    public func delete(deleteRunRules: Bool? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.evaluators.delete(evaluatorId: self.evaluatorId, LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteEvaluatorIdQuery(deleteRunRules: deleteRunRules))
    }
}
