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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Traces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(
                traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTraceResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Traces.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Traces.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/traces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Traces.Runs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Traces.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cursor: String?
        public var filter: String?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var selects: [LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery.Selects]?

        public init(
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cursor: String? = nil,
            filter: String? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            selects: [LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery.Selects]? = nil
        ) {
            self.projectId = projectId
            self.cursor = cursor
            self.filter = filter
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.pageSize = pageSize
            self.selects = selects
        }
    }
}

extension LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery.Selects {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Traces.Runs.Request.ListQuery {
    public enum Selects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id = "ID"
        case name = "NAME"
        case runType = "RUN_TYPE"
        case status = "STATUS"
        case startTime = "START_TIME"
        case endTime = "END_TIME"
        case latencySeconds = "LATENCY_SECONDS"
        case firstTokenTime = "FIRST_TOKEN_TIME"
        case error = "ERROR"
        case errorPreview = "ERROR_PREVIEW"
        case extra = "EXTRA"
        case metadata = "METADATA"
        case events = "EVENTS"
        case inputs = "INPUTS"
        case inputsPreview = "INPUTS_PREVIEW"
        case outputs = "OUTPUTS"
        case outputsPreview = "OUTPUTS_PREVIEW"
        case manifest = "MANIFEST"
        case parentRunIds = "PARENT_RUN_IDS"
        case projectId = "PROJECT_ID"
        case traceId = "TRACE_ID"
        case threadId = "THREAD_ID"
        case dottedOrder = "DOTTED_ORDER"
        case isRoot = "IS_ROOT"
        case referenceExampleId = "REFERENCE_EXAMPLE_ID"
        case referenceDatasetId = "REFERENCE_DATASET_ID"
        case totalTokens = "TOTAL_TOKENS"
        case promptTokens = "PROMPT_TOKENS"
        case completionTokens = "COMPLETION_TOKENS"
        case totalCost = "TOTAL_COST"
        case promptCost = "PROMPT_COST"
        case completionCost = "COMPLETION_COST"
        case promptTokenDetails = "PROMPT_TOKEN_DETAILS"
        case completionTokenDetails = "COMPLETION_TOKEN_DETAILS"
        case promptCostDetails = "PROMPT_COST_DETAILS"
        case completionCostDetails = "COMPLETION_COST_DETAILS"
        case priceModelId = "PRICE_MODEL_ID"
        case tags = "TAGS"
        case appPath = "APP_PATH"
        case attachments = "ATTACHMENTS"
        case threadEvaluationTime = "THREAD_EVALUATION_TIME"
        case isInDataset = "IS_IN_DATASET"
        case lastQueuedAt = "LAST_QUEUED_AT"
        case shareUrl = "SHARE_URL"
        case feedbackStats = "FEEDBACK_STATS"
        case lsUserId = "LS_USER_ID"
        case insertedAt = "INSERTED_AT"
    }
}
