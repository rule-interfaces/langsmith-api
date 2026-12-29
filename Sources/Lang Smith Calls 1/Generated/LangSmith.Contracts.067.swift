public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            func list(threadId: String, _ query: LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadTracesResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Traces: HTTP.Interface {}

extension LangSmithContracts.API.V2.Threads.Traces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/threads"
        \.threadId
        "traces"
        HTTP.Query.form(LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Traces {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Threads.Traces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cursor: String?
        public var filter: String?
        public var pageSize: Int64?
        public var selects: [LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery.Selects]?
        public var traceFilter: String?
        public var treeFilter: String?

        public init(
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cursor: String? = nil,
            filter: String? = nil,
            pageSize: Int64? = nil,
            selects: [LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery.Selects]? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil
        ) {
            self.projectId = projectId
            self.cursor = cursor
            self.filter = filter
            self.pageSize = pageSize
            self.selects = selects
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery.Selects {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery {
    public enum Selects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case threadId = "THREAD_ID"
        case traceId = "TRACE_ID"
        case op = "OP"
        case promptTokens = "PROMPT_TOKENS"
        case completionTokens = "COMPLETION_TOKENS"
        case totalTokens = "TOTAL_TOKENS"
        case startTime = "START_TIME"
        case endTime = "END_TIME"
        case latency = "LATENCY"
        case firstTokenTime = "FIRST_TOKEN_TIME"
        case inputsPreview = "INPUTS_PREVIEW"
        case outputsPreview = "OUTPUTS_PREVIEW"
        case inputs = "INPUTS"
        case outputs = "OUTPUTS"
        case error = "ERROR"
        case promptCost = "PROMPT_COST"
        case completionCost = "COMPLETION_COST"
        case totalCost = "TOTAL_COST"
        case promptTokenDetails = "PROMPT_TOKEN_DETAILS"
        case completionTokenDetails = "COMPLETION_TOKEN_DETAILS"
        case promptCostDetails = "PROMPT_COST_DETAILS"
        case completionCostDetails = "COMPLETION_COST_DETAILS"
        case name = "NAME"
        case errorPreview = "ERROR_PREVIEW"
        case turnNumber = "TURN_NUMBER"
    }
}
