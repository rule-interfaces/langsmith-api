public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Runs.Rules {
    public struct DecisionModels: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Rules {
    public var decisionModels: LangSmith.Path.V1.Runs.Rules.DecisionModels { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Rules.DecisionModels {
    public func create(
        displayName: String,
        prompt: [[JSON]],
        questions: [String: LangSmith.DecisionModelQuestion],
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        templateFormat: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.TemplateFormat? = nil,
        variableMapping: [String: String]? = nil,
        provider: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.Provider? = nil,
        model: String? = nil,
        baseUrl: String? = nil,
        modelHeaders: [String: String]? = nil,
        timeoutSeconds: Int64? = nil,
        maxRetries: Int64? = nil,
        playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        samplingRate: Double? = nil,
        filter: String? = nil,
        groupBy: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunRules {
        try await self.contract.v1.runs.rules.decisionModels.create(
            LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create(
                displayName: displayName,
                prompt: prompt,
                questions: questions,
                sessionId: sessionId,
                datasetId: datasetId,
                templateFormat: templateFormat,
                variableMapping: variableMapping,
                provider: provider,
                model: model,
                baseUrl: baseUrl,
                modelHeaders: modelHeaders,
                timeoutSeconds: timeoutSeconds,
                maxRetries: maxRetries,
                playgroundSettingsId: playgroundSettingsId,
                samplingRate: samplingRate,
                filter: filter,
                groupBy: groupBy
            )
        )
    }
}
