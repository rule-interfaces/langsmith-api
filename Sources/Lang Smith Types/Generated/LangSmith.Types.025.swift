public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunRules: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var displayName: String
        public var samplingRate: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var evaluatorVersion: Int64
        public var isEnabled: Bool?
        public var disabledReason: String?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionName: String?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetName: String?
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var threadFilter: String?
        public var addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToAnnotationQueueName: String?
        public var addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetName: String?
        public var addToDatasetPreferCorrection: Bool?
        public var correctionsDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var useCorrectionsDataset: Bool?
        public var numFewShotExamples: Int64?
        public var evaluators: [LangSmith.EvaluatorTopLevel]?
        public var codeEvaluators: [LangSmith.CodeEvaluatorTopLevel]?
        public var alerts: [LangSmith.RunRulesPagerdutyAlert]?
        public var webhooks: [LangSmith.RunRulesWebhook]?
        public var extendOnly: Bool?
        public var isManagedEvaluator: Bool?
        public var isTracingDisabled: Bool?
        public var extendEvaluatorTraceRetention: Bool?
        public var extendDatasetTraceRetention: Bool?
        public var extendAnnotationQueueTraceRetention: Bool?
        public var extendWebhookTraceRetention: Bool?
        public var includeExtendedStats: Bool?
        public var backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var backfillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var backfillStatus: String?
        public var backfillProgress: Double?
        public var backfillError: String?
        public var backfillCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var transient: Bool?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var evaluatorName: String?
        public var evaluatorType: String?
        public var alignmentAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var groupBy: LangSmith.RunRules.GroupBy?
        public var spendLimit: LangSmith.RunRuleSpendLimitOutput?
        public var effectiveSpendLimit: LangSmith.RunRuleSpendLimitOutput?
        public var traceCount: Int64?
        public var spendUsd: Double?

        @inline(never)
        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            displayName: String,
            samplingRate: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            evaluatorVersion: Int64,
            isEnabled: Bool? = nil,
            disabledReason: String? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionName: String? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetName: String? = nil,
            filter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil,
            threadFilter: String? = nil,
            addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            addToAnnotationQueueName: String? = nil,
            addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            addToDatasetName: String? = nil,
            addToDatasetPreferCorrection: Bool? = nil,
            correctionsDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            useCorrectionsDataset: Bool? = nil,
            numFewShotExamples: Int64? = nil,
            evaluators: [LangSmith.EvaluatorTopLevel]? = nil,
            codeEvaluators: [LangSmith.CodeEvaluatorTopLevel]? = nil,
            alerts: [LangSmith.RunRulesPagerdutyAlert]? = nil,
            webhooks: [LangSmith.RunRulesWebhook]? = nil,
            extendOnly: Bool? = nil,
            isManagedEvaluator: Bool? = nil,
            isTracingDisabled: Bool? = nil,
            extendEvaluatorTraceRetention: Bool? = nil,
            extendDatasetTraceRetention: Bool? = nil,
            extendAnnotationQueueTraceRetention: Bool? = nil,
            extendWebhookTraceRetention: Bool? = nil,
            includeExtendedStats: Bool? = nil,
            backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            backfillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            backfillStatus: String? = nil,
            backfillProgress: Double? = nil,
            backfillError: String? = nil,
            backfillCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transient: Bool? = nil,
            evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            evaluatorName: String? = nil,
            evaluatorType: String? = nil,
            alignmentAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            groupBy: LangSmith.RunRules.GroupBy? = nil,
            spendLimit: LangSmith.RunRuleSpendLimitOutput? = nil,
            effectiveSpendLimit: LangSmith.RunRuleSpendLimitOutput? = nil,
            traceCount: Int64? = nil,
            spendUsd: Double? = nil
        ) {
            self.id = id
            self.tenantId = tenantId
            self.displayName = displayName
            self.samplingRate = samplingRate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.evaluatorVersion = evaluatorVersion
            self.isEnabled = isEnabled
            self.disabledReason = disabledReason
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.threadFilter = threadFilter
            self.addToAnnotationQueueId = addToAnnotationQueueId
            self.addToAnnotationQueueName = addToAnnotationQueueName
            self.addToDatasetId = addToDatasetId
            self.addToDatasetName = addToDatasetName
            self.addToDatasetPreferCorrection = addToDatasetPreferCorrection
            self.correctionsDatasetId = correctionsDatasetId
            self.useCorrectionsDataset = useCorrectionsDataset
            self.numFewShotExamples = numFewShotExamples
            self.evaluators = evaluators
            self.codeEvaluators = codeEvaluators
            self.alerts = alerts
            self.webhooks = webhooks
            self.extendOnly = extendOnly
            self.isManagedEvaluator = isManagedEvaluator
            self.isTracingDisabled = isTracingDisabled
            self.extendEvaluatorTraceRetention = extendEvaluatorTraceRetention
            self.extendDatasetTraceRetention = extendDatasetTraceRetention
            self.extendAnnotationQueueTraceRetention = extendAnnotationQueueTraceRetention
            self.extendWebhookTraceRetention = extendWebhookTraceRetention
            self.includeExtendedStats = includeExtendedStats
            self.backfillFrom = backfillFrom
            self.backfillId = backfillId
            self.backfillStatus = backfillStatus
            self.backfillProgress = backfillProgress
            self.backfillError = backfillError
            self.backfillCompletedAt = backfillCompletedAt
            self.transient = transient
            self.evaluatorId = evaluatorId
            self.evaluatorName = evaluatorName
            self.evaluatorType = evaluatorType
            self.alignmentAnnotationQueueId = alignmentAnnotationQueueId
            self.groupBy = groupBy
            self.spendLimit = spendLimit
            self.effectiveSpendLimit = effectiveSpendLimit
            self.traceCount = traceCount
            self.spendUsd = spendUsd
        }
    }
}

extension LangSmith.RunRules.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thread_id": .threadId
            case "trajectory_id": .trajectoryId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threadId: "thread_id"
        case .trajectoryId: "trajectory_id"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunRules {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threadId
        case trajectoryId
        case other(String)
    }
}
