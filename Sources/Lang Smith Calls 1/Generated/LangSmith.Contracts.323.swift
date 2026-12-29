public import Form
public import JSON
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct Evaluators: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var evaluators: LangSmith.Path.V1.Platform.Evaluators { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Evaluators {
    public func list(
        type: String? = nil,
        nameContains: String? = nil,
        tagValueId: LangSmith.Joined<String>? = nil,
        feedbackKey: String? = nil,
        resourceId: LangSmith.Joined<String>? = nil,
        agentId: String? = nil,
        metadata: String? = nil,
        sortBy: String? = nil,
        sortByDesc: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsListEvaluatorsResponse {
        try await self.contract.v1.platform.evaluators.list(
            LangSmithContracts4.V1.Platform.Evaluators.Request.ListQuery(
                type: type,
                nameContains: nameContains,
                tagValueId: tagValueId,
                feedbackKey: feedbackKey,
                resourceId: resourceId,
                agentId: agentId,
                metadata: metadata,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                limit: limit,
                offset: offset
            )
        )
    }

    public func create(
        codeEvaluator: LangSmith.EvaluatorsCreateCodeEvaluatorRequest? = nil,
        llmEvaluator: LangSmith.EvaluatorsCreateLLMEvaluatorRequest? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        type: LangSmithContracts4.V1.Platform.Evaluators.Request.Create.TypeValue? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsCreateEvaluatorResponse {
        try await self.contract.v1.platform.evaluators.create(
            LangSmithContracts4.V1.Platform.Evaluators.Request.Create(codeEvaluator: codeEvaluator, llmEvaluator: llmEvaluator, metadata: metadata, name: name, type: type)
        )
    }

    public func delete(evaluatorIds: LangSmith.Joined<String>, deleteRunRules: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsBulkDeleteEvaluatorsResponse {
        try await self.contract.v1.platform.evaluators.delete(LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteQuery(evaluatorIds: evaluatorIds, deleteRunRules: deleteRunRules))
    }
}
