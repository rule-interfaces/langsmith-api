public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var decisionModels: LangSmithContracts2.V1.Runs.Rules.DecisionModels { get }
            var trajectoryModels: LangSmithContracts2.V1.Runs.Rules.TrajectoryModels { get }
            var validate: LangSmithContracts2.V1.Runs.Rules.Validate { get }
            var logs: LangSmithContracts2.V1.Runs.Rules.Logs { get }
            var lastApplied: LangSmithContracts2.V1.Runs.Rules.LastApplied { get }
            var trigger: LangSmithContracts2.V1.Runs.Rules.Trigger { get }
            func list(_ query: LangSmithContracts2.V1.Runs.Rules.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.RunRules]
            func create(_ request: LangSmithContracts2.V1.Runs.Rules.Request.Create) async throws(LangSmith.Failure) -> LangSmith.RunRules
            func update(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Runs.Rules.Request.Update) async throws(LangSmith.Failure) -> LangSmith.RunRules
            func delete(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func triggerRuleId(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs/rules"
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Rules.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/rules"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Rules.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Rules.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.TriggerRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "trigger"
    }
}

extension LangSmithContracts2.V1.Runs.Rules {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: LangSmithContracts2.V1.Runs.Rules.Request.ListQuery.TypeValue?
        public var nameContains: String?
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeBackfillProgress: Bool?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: LangSmithContracts2.V1.Runs.Rules.Request.ListQuery.TypeValue? = nil,
            nameContains: String? = nil,
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeBackfillProgress: Bool? = nil
        ) {
            self.datasetId = datasetId
            self.sessionId = sessionId
            self.type = type
            self.nameContains = nameContains
            self.id = id
            self.evaluatorId = evaluatorId
            self.tagValueId = tagValueId
            self.includeBackfillProgress = includeBackfillProgress
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var samplingRate: Double
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isEnabled: Bool?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var threadFilter: String?
        public var backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var useCorrectionsDataset: Bool?
        public var numFewShotExamples: Int64?
        public var extendOnly: Bool?
        public var isTracingDisabled: Bool?
        public var extendEvaluatorTraceRetention: Bool?
        public var extendDatasetTraceRetention: Bool?
        public var extendAnnotationQueueTraceRetention: Bool?
        public var extendWebhookTraceRetention: Bool?
        public var transient: Bool?
        public var addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetPreferCorrection: Bool?
        public var evaluators: [LangSmith.EvaluatorTopLevel]?
        public var codeEvaluators: [LangSmith.CodeEvaluatorTopLevel]?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var alerts: [LangSmith.RunRulesPagerdutyAlert]?
        public var webhooks: [LangSmith.RunRulesWebhook]?
        public var evaluatorVersion: Int64?
        public var createAlignmentQueue: Bool?
        public var includeExtendedStats: Bool?
        public var groupBy: LangSmithContracts2.V1.Runs.Rules.Request.Create.GroupBy?
        public var spendLimit: LangSmith.RunRuleSpendLimitInput?
        public var tracerSessionIssueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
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
        ) {
            self.displayName = displayName
            self.samplingRate = samplingRate
            self.sessionId = sessionId
            self.isEnabled = isEnabled
            self.datasetId = datasetId
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.threadFilter = threadFilter
            self.backfillFrom = backfillFrom
            self.useCorrectionsDataset = useCorrectionsDataset
            self.numFewShotExamples = numFewShotExamples
            self.extendOnly = extendOnly
            self.isTracingDisabled = isTracingDisabled
            self.extendEvaluatorTraceRetention = extendEvaluatorTraceRetention
            self.extendDatasetTraceRetention = extendDatasetTraceRetention
            self.extendAnnotationQueueTraceRetention = extendAnnotationQueueTraceRetention
            self.extendWebhookTraceRetention = extendWebhookTraceRetention
            self.transient = transient
            self.addToAnnotationQueueId = addToAnnotationQueueId
            self.addToDatasetId = addToDatasetId
            self.addToDatasetPreferCorrection = addToDatasetPreferCorrection
            self.evaluators = evaluators
            self.codeEvaluators = codeEvaluators
            self.evaluatorId = evaluatorId
            self.alerts = alerts
            self.webhooks = webhooks
            self.evaluatorVersion = evaluatorVersion
            self.createAlignmentQueue = createAlignmentQueue
            self.includeExtendedStats = includeExtendedStats
            self.groupBy = groupBy
            self.spendLimit = spendLimit
            self.tracerSessionIssueId = tracerSessionIssueId
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var samplingRate: Double
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isEnabled: Bool?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var threadFilter: String?
        public var backfillFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var useCorrectionsDataset: Bool?
        public var numFewShotExamples: Int64?
        public var extendOnly: Bool?
        public var isTracingDisabled: Bool?
        public var extendEvaluatorTraceRetention: Bool?
        public var extendDatasetTraceRetention: Bool?
        public var extendAnnotationQueueTraceRetention: Bool?
        public var extendWebhookTraceRetention: Bool?
        public var transient: Bool?
        public var addToAnnotationQueueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var addToDatasetPreferCorrection: Bool?
        public var evaluators: [LangSmith.EvaluatorTopLevel]?
        public var codeEvaluators: [LangSmith.CodeEvaluatorTopLevel]?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var alerts: [LangSmith.RunRulesPagerdutyAlert]?
        public var webhooks: [LangSmith.RunRulesWebhook]?
        public var evaluatorVersion: Int64?
        public var createAlignmentQueue: Bool?
        public var includeExtendedStats: Bool?
        public var groupBy: LangSmithContracts2.V1.Runs.Rules.Request.Update.GroupBy?
        public var spendLimit: LangSmith.RunRuleSpendLimitInput?

        public init(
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
        ) {
            self.displayName = displayName
            self.samplingRate = samplingRate
            self.sessionId = sessionId
            self.isEnabled = isEnabled
            self.datasetId = datasetId
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.threadFilter = threadFilter
            self.backfillFrom = backfillFrom
            self.useCorrectionsDataset = useCorrectionsDataset
            self.numFewShotExamples = numFewShotExamples
            self.extendOnly = extendOnly
            self.isTracingDisabled = isTracingDisabled
            self.extendEvaluatorTraceRetention = extendEvaluatorTraceRetention
            self.extendDatasetTraceRetention = extendDatasetTraceRetention
            self.extendAnnotationQueueTraceRetention = extendAnnotationQueueTraceRetention
            self.extendWebhookTraceRetention = extendWebhookTraceRetention
            self.transient = transient
            self.addToAnnotationQueueId = addToAnnotationQueueId
            self.addToDatasetId = addToDatasetId
            self.addToDatasetPreferCorrection = addToDatasetPreferCorrection
            self.evaluators = evaluators
            self.codeEvaluators = codeEvaluators
            self.evaluatorId = evaluatorId
            self.alerts = alerts
            self.webhooks = webhooks
            self.evaluatorVersion = evaluatorVersion
            self.createAlignmentQueue = createAlignmentQueue
            self.includeExtendedStats = includeExtendedStats
            self.groupBy = groupBy
            self.spendLimit = spendLimit
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Runs.Rules.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case session
        case dataset
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Request.Create.GroupBy {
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

extension LangSmithContracts2.V1.Runs.Rules.Request.Create {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threadId
        case trajectoryId
        case other(String)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Request.Update.GroupBy {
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

extension LangSmithContracts2.V1.Runs.Rules.Request.Update {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threadId
        case trajectoryId
        case other(String)
    }
}
