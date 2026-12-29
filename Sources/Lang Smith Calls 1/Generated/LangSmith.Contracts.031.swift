public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Runs.Query { get }
            var rules: LangSmithContracts.API.V2.Runs.Rules { get }
            var users: LangSmithContracts.API.V2.Runs.Users { get }
            var url: LangSmithContracts.API.V2.Runs.Url { get }
            var share: LangSmithContracts.API.V2.Runs.Share { get }
            func get(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts.API.V2.Runs.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.QueryRunResponse
            func shareRunId(
                runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts.API.V2.Runs.Request.ShareRunId
            ) async throws(LangSmith.Failure) -> LangSmith.ShareCreateShareTokenResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/runs/rules")
        "api/v2/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts.API.V2.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Runs.ShareRunId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "share"
        HTTP.Body.json(LangSmithContracts.API.V2.Runs.Request.ShareRunId.self)
    }
}

extension LangSmithContracts.API.V2.Runs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var selects: [LangSmithContracts.API.V2.Runs.Request.GetQuery.Selects]?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            selects: [LangSmithContracts.API.V2.Runs.Request.GetQuery.Selects]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.projectId = projectId
            self.selects = selects
            self.startTime = startTime
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareRunId: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.sessionId = sessionId
            self.traceId = traceId
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Request.GetQuery.Selects {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Runs.Request.GetQuery {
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
