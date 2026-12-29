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
    public struct RuleLog: Hashable, Sendable, JSON.Coded {
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var runName: String?
        public var runType: String?
        public var runSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var applicationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var addToAnnotationQueue: LangSmith.RuleLogActionResponse?
        public var addToDataset: LangSmith.RuleLogActionResponse?
        public var evaluators: LangSmith.RuleLogActionResponse?
        public var alerts: LangSmith.RuleLogActionResponse?
        public var webhooks: LangSmith.RuleLogActionResponse?
        public var extendOnly: LangSmith.RuleLogActionResponse?
        public var threadId: String?

        public init(
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runName: String? = nil,
            runType: String? = nil,
            runSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            applicationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            addToAnnotationQueue: LangSmith.RuleLogActionResponse? = nil,
            addToDataset: LangSmith.RuleLogActionResponse? = nil,
            evaluators: LangSmith.RuleLogActionResponse? = nil,
            alerts: LangSmith.RuleLogActionResponse? = nil,
            webhooks: LangSmith.RuleLogActionResponse? = nil,
            extendOnly: LangSmith.RuleLogActionResponse? = nil,
            threadId: String? = nil
        ) {
            self.ruleId = ruleId
            self.runId = runId
            self.startTime = startTime
            self.endTime = endTime
            self.runName = runName
            self.runType = runType
            self.runSessionId = runSessionId
            self.runTraceId = runTraceId
            self.applicationTime = applicationTime
            self.addToAnnotationQueue = addToAnnotationQueue
            self.addToDataset = addToDataset
            self.evaluators = evaluators
            self.alerts = alerts
            self.webhooks = webhooks
            self.extendOnly = extendOnly
            self.threadId = threadId
        }
    }
}
