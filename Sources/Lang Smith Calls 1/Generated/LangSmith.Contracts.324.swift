public import Form
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Evaluators {
    public struct Spend: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Evaluators {
    public var spend: LangSmith.Path.V1.Platform.Evaluators.Spend { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Evaluators.Spend {
    public func get(
        periodStart: String,
        groupBy: String? = nil,
        evaluatorId: String? = nil,
        sessionId: String? = nil,
        datasetId: String? = nil,
        resourceId: LangSmith.Joined<String>? = nil,
        type: String? = nil,
        feedbackKey: String? = nil,
        tagValueId: LangSmith.Joined<String>? = nil,
        agentId: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsGetEvaluatorSpendResponse {
        try await self.contract.v1.platform.evaluators.spend.get(
            LangSmithContracts4.V1.Platform.Evaluators.Spend.Request.GetQuery(
                periodStart: periodStart,
                groupBy: groupBy,
                evaluatorId: evaluatorId,
                sessionId: sessionId,
                datasetId: datasetId,
                resourceId: resourceId,
                type: type,
                feedbackKey: feedbackKey,
                tagValueId: tagValueId,
                agentId: agentId
            )
        )
    }
}
