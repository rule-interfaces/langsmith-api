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
    public struct RulesRule: Hashable, Sendable, JSON.Coded {
        public var addToDatasetPreferCorrection: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayName: String
        public var evaluatorVersion: Int64
        public var extendOnly: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var includeExtendedStats: Bool
        public var isEnabled: Bool
        public var isManagedEvaluator: Bool
        public var isTracingDisabled: Bool
        public var samplingRate: Double
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transient: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var useCorrectionsDataset: Bool
        public var addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToAnnotationQueueName: String?
        public var addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetName: String?
        public var alerts: [LangSmith.RulesAlert]?
        public var alignmentAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var backfillCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var backfillError: String?
        public var backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var backfillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var backfillProgress: Double?
        public var backfillStatus: String?
        public var codeEvaluators: [LangSmith.RulesCodeEvaluator]?
        public var correctionsDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetName: String?
        public var disabledReason: String?
        public var effectiveSpendLimit: LangSmith.RulesSpendLimit?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var evaluatorName: String?
        public var evaluatorType: String?
        public var evaluators: [LangSmith.RulesEvaluator]?
        public var extendAnnotationQueueTraceRetention: Bool?
        public var extendDatasetTraceRetention: Bool?
        public var extendEvaluatorTraceRetention: Bool?
        public var extendWebhookTraceRetention: Bool?
        public var filter: String?
        public var groupBy: LangSmith.RulesRule.GroupBy?
        public var numFewShotExamples: Int64?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var projectName: String?
        public var spendLimit: LangSmith.RulesSpendLimit?
        public var spendUsd: Double?
        public var threadFilter: String?
        public var traceCount: Int64?
        public var traceFilter: String?
        public var treeFilter: String?
        public var webhooks: [LangSmith.RulesWebhook]?

        @inline(never)
        public init(
            addToDatasetPreferCorrection: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayName: String,
            evaluatorVersion: Int64,
            extendOnly: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            includeExtendedStats: Bool,
            isEnabled: Bool,
            isManagedEvaluator: Bool,
            isTracingDisabled: Bool,
            samplingRate: Double,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transient: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            useCorrectionsDataset: Bool,
            addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            addToAnnotationQueueName: String? = nil,
            addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            addToDatasetName: String? = nil,
            alerts: [LangSmith.RulesAlert]? = nil,
            alignmentAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            backfillCompletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            backfillError: String? = nil,
            backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            backfillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            backfillProgress: Double? = nil,
            backfillStatus: String? = nil,
            codeEvaluators: [LangSmith.RulesCodeEvaluator]? = nil,
            correctionsDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetName: String? = nil,
            disabledReason: String? = nil,
            effectiveSpendLimit: LangSmith.RulesSpendLimit? = nil,
            evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            evaluatorName: String? = nil,
            evaluatorType: String? = nil,
            evaluators: [LangSmith.RulesEvaluator]? = nil,
            extendAnnotationQueueTraceRetention: Bool? = nil,
            extendDatasetTraceRetention: Bool? = nil,
            extendEvaluatorTraceRetention: Bool? = nil,
            extendWebhookTraceRetention: Bool? = nil,
            filter: String? = nil,
            groupBy: LangSmith.RulesRule.GroupBy? = nil,
            numFewShotExamples: Int64? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            projectName: String? = nil,
            spendLimit: LangSmith.RulesSpendLimit? = nil,
            spendUsd: Double? = nil,
            threadFilter: String? = nil,
            traceCount: Int64? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil,
            webhooks: [LangSmith.RulesWebhook]? = nil
        ) {
            self.addToDatasetPreferCorrection = addToDatasetPreferCorrection
            self.createdAt = createdAt
            self.displayName = displayName
            self.evaluatorVersion = evaluatorVersion
            self.extendOnly = extendOnly
            self.id = id
            self.includeExtendedStats = includeExtendedStats
            self.isEnabled = isEnabled
            self.isManagedEvaluator = isManagedEvaluator
            self.isTracingDisabled = isTracingDisabled
            self.samplingRate = samplingRate
            self.tenantId = tenantId
            self.transient = transient
            self.updatedAt = updatedAt
            self.useCorrectionsDataset = useCorrectionsDataset
            self.addToAnnotationQueueId = addToAnnotationQueueId
            self.addToAnnotationQueueName = addToAnnotationQueueName
            self.addToDatasetId = addToDatasetId
            self.addToDatasetName = addToDatasetName
            self.alerts = alerts
            self.alignmentAnnotationQueueId = alignmentAnnotationQueueId
            self.backfillCompletedAt = backfillCompletedAt
            self.backfillError = backfillError
            self.backfillFrom = backfillFrom
            self.backfillId = backfillId
            self.backfillProgress = backfillProgress
            self.backfillStatus = backfillStatus
            self.codeEvaluators = codeEvaluators
            self.correctionsDatasetId = correctionsDatasetId
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.disabledReason = disabledReason
            self.effectiveSpendLimit = effectiveSpendLimit
            self.evaluatorId = evaluatorId
            self.evaluatorName = evaluatorName
            self.evaluatorType = evaluatorType
            self.evaluators = evaluators
            self.extendAnnotationQueueTraceRetention = extendAnnotationQueueTraceRetention
            self.extendDatasetTraceRetention = extendDatasetTraceRetention
            self.extendEvaluatorTraceRetention = extendEvaluatorTraceRetention
            self.extendWebhookTraceRetention = extendWebhookTraceRetention
            self.filter = filter
            self.groupBy = groupBy
            self.numFewShotExamples = numFewShotExamples
            self.projectId = projectId
            self.projectName = projectName
            self.spendLimit = spendLimit
            self.spendUsd = spendUsd
            self.threadFilter = threadFilter
            self.traceCount = traceCount
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.webhooks = webhooks
        }
    }
}

extension LangSmith.RulesRule.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THREAD_ID": .threadId
            case "TRAJECTORY_ID": .trajectoryId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threadId: "THREAD_ID"
        case .trajectoryId: "TRAJECTORY_ID"
        case .other(let value): value
        }
    }
}

extension LangSmith.RulesRule {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threadId
        case trajectoryId
        case other(String)
    }
}
