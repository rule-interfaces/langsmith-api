public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs.Rules {
    public struct Validate: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Rules {
    public var validate: LangSmith.Path.V1.Runs.Rules.Validate { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Rules.Validate {
    public func callAsFunction(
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
        groupBy: LangSmithContracts2.V1.Runs.Rules.Validate.RequestValues.CallAsFunction.GroupBy? = nil,
        spendLimit: LangSmith.RunRuleSpendLimitInput? = nil,
        tracerSessionIssueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        testInputs: JSON? = nil,
        testOutputs: JSON? = nil,
        testReferenceOutputs: JSON? = nil,
        testAttachments: JSON? = nil,
        testThreadId: String? = nil,
        validateProjectCompatibility: Bool? = nil
    ) async throws(LangSmith.Failure) -> [JSON] {
        try await self.contract.v1.runs.rules.validate(
            LangSmithContracts2.V1.Runs.Rules.Validate.RequestValues.CallAsFunction(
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
                tracerSessionIssueId: tracerSessionIssueId,
                testInputs: testInputs,
                testOutputs: testOutputs,
                testReferenceOutputs: testReferenceOutputs,
                testAttachments: testAttachments,
                testThreadId: testThreadId,
                validateProjectCompatibility: validateProjectCompatibility
            )
        )
    }
}
