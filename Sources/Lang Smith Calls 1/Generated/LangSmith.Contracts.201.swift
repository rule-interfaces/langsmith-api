public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs {
    public struct Rules: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var rules: LangSmith.Path.V1.Runs.Rules { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Rules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: LangSmithContracts2.V1.Runs.Rules.Request.ListQuery.TypeValue? = nil,
        nameContains: String? = nil,
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeBackfillProgress: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.RunRules] {
        try await self.contract.v1.runs.rules.list(
            LangSmithContracts2.V1.Runs.Rules.Request.ListQuery(
                datasetId: datasetId,
                sessionId: sessionId,
                type: type,
                nameContains: nameContains,
                id: id,
                evaluatorId: evaluatorId,
                tagValueId: tagValueId,
                includeBackfillProgress: includeBackfillProgress
            )
        )
    }

    public func create(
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
        groupBy: LangSmithContracts2.V1.Runs.Rules.Request.Create.GroupBy? = nil,
        spendLimit: LangSmith.RunRuleSpendLimitInput? = nil,
        tracerSessionIssueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunRules {
        try await self.contract.v1.runs.rules.create(
            LangSmithContracts2.V1.Runs.Rules.Request.Create(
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
                spendLimit: spendLimit,
                tracerSessionIssueId: tracerSessionIssueId
            )
        )
    }
}
