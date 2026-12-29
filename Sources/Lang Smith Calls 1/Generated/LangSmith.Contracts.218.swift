public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs {
    public struct Rule: Sendable {
        package let contract: LangSmithContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs {
    public func rule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Runs.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension LangSmith.Path.V1.Runs.Rule {
    public func update(
        displayName: String,
        samplingRate: Double,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isEnabled: Bool? = nil,
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filter: String? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil,
        threadFilter: String? = nil,
        backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        useCorrectionsDataset: Bool? = nil,
        numFewShotExamples: Int64? = nil,
        extendOnly: Bool? = nil,
        isTracingDisabled: Bool? = nil,
        extendEvaluatorTraceRetention: Bool? = nil,
        extendDatasetTraceRetention: Bool? = nil,
        extendAnnotationQueueTraceRetention: Bool? = nil,
        extendWebhookTraceRetention: Bool? = nil,
        transient: Bool? = nil,
        addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        addToDatasetPreferCorrection: Bool? = nil,
        evaluators: [LangSmith.EvaluatorTopLevel]? = nil,
        codeEvaluators: [LangSmith.CodeEvaluatorTopLevel]? = nil,
        evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        alerts: [LangSmith.RunRulesPagerdutyAlert]? = nil,
        webhooks: [LangSmith.RunRulesWebhook]? = nil,
        evaluatorVersion: Int64? = nil,
        createAlignmentQueue: Bool? = nil,
        includeExtendedStats: Bool? = nil,
        groupBy: LangSmithContracts2.V1.Runs.Rules.Request.Update.GroupBy? = nil,
        spendLimit: LangSmith.RunRuleSpendLimitInput? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunRules {
        try await self.contract.v1.runs.rules.update(
            ruleId: self.ruleId,
            LangSmithContracts2.V1.Runs.Rules.Request.Update(
                displayName: displayName,
                samplingRate: samplingRate,
                sessionId: sessionId,
                isEnabled: isEnabled,
                datasetId: datasetId,
                filter: filter,
                traceFilter: traceFilter,
                treeFilter: treeFilter,
                threadFilter: threadFilter,
                backfillFrom: backfillFrom,
                useCorrectionsDataset: useCorrectionsDataset,
                numFewShotExamples: numFewShotExamples,
                extendOnly: extendOnly,
                isTracingDisabled: isTracingDisabled,
                extendEvaluatorTraceRetention: extendEvaluatorTraceRetention,
                extendDatasetTraceRetention: extendDatasetTraceRetention,
                extendAnnotationQueueTraceRetention: extendAnnotationQueueTraceRetention,
                extendWebhookTraceRetention: extendWebhookTraceRetention,
                transient: transient,
                addToAnnotationQueueId: addToAnnotationQueueId,
                addToDatasetId: addToDatasetId,
                addToDatasetPreferCorrection: addToDatasetPreferCorrection,
                evaluators: evaluators,
                codeEvaluators: codeEvaluators,
                evaluatorId: evaluatorId,
                alerts: alerts,
                webhooks: webhooks,
                evaluatorVersion: evaluatorVersion,
                createAlignmentQueue: createAlignmentQueue,
                includeExtendedStats: includeExtendedStats,
                groupBy: groupBy,
                spendLimit: spendLimit
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.runs.rules.delete(ruleId: self.ruleId) }

    public func trigger() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.runs.rules.triggerRuleId(ruleId: self.ruleId) }
}
