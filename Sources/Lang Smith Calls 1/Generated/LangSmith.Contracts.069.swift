public import Async_Sequence
public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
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

extension LangSmithContracts.API.V2.Traces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func stream(
                _ request: LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.SharedSSEEvent, LangSmith.Failure>
            func callAsFunction(_ request: LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTracesResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Traces.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Traces.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/traces/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Traces.Query.Stream: HTTP.Streaming {
    public typealias Part = LangSmith.SharedSSEEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/traces/query"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text, end: .part("event", ["end"])) }
}

extension LangSmithContracts.API.V2.Traces.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Traces.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aiSearch: String?
        public var cursor: String?
        public var maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var selects: [LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.Selects]?
        public var semFilter: String?
        public var traceFilter: String?
        public var traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var treeFilter: String?

        public init(
            aiSearch: String? = nil,
            cursor: String? = nil,
            maxFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minFeedbackModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            selects: [LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.Selects]? = nil,
            semFilter: String? = nil,
            traceFilter: String? = nil,
            traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            treeFilter: String? = nil
        ) {
            self.aiSearch = aiSearch
            self.cursor = cursor
            self.maxFeedbackModifiedAt = maxFeedbackModifiedAt
            self.maxStartTime = maxStartTime
            self.minFeedbackModifiedAt = minFeedbackModifiedAt
            self.minStartTime = minStartTime
            self.pageSize = pageSize
            self.projectId = projectId
            self.selects = selects
            self.semFilter = semFilter
            self.traceFilter = traceFilter
            self.traceIds = traceIds
            self.treeFilter = treeFilter
        }
    }
}

extension LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction.Selects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ID": .id
            case "NAME": .name
            case "RUN_TYPE": .runType
            case "STATUS": .status
            case "START_TIME": .startTime
            case "END_TIME": .endTime
            case "LATENCY_SECONDS": .latencySeconds
            case "FIRST_TOKEN_TIME": .firstTokenTime
            case "ERROR": .error
            case "ERROR_PREVIEW": .errorPreview
            case "EXTRA": .extra
            case "METADATA": .metadata
            case "EVENTS": .events
            case "INPUTS": .inputs
            case "INPUTS_PREVIEW": .inputsPreview
            case "OUTPUTS": .outputs
            case "OUTPUTS_PREVIEW": .outputsPreview
            case "MANIFEST": .manifest
            case "PARENT_RUN_IDS": .parentRunIds
            case "PROJECT_ID": .projectId
            case "TRACE_ID": .traceId
            case "THREAD_ID": .threadId
            case "DOTTED_ORDER": .dottedOrder
            case "IS_ROOT": .isRoot
            case "REFERENCE_EXAMPLE_ID": .referenceExampleId
            case "REFERENCE_DATASET_ID": .referenceDatasetId
            case "TOTAL_TOKENS": .totalTokens
            case "PROMPT_TOKENS": .promptTokens
            case "COMPLETION_TOKENS": .completionTokens
            case "TOTAL_COST": .totalCost
            case "PROMPT_COST": .promptCost
            case "COMPLETION_COST": .completionCost
            case "PROMPT_TOKEN_DETAILS": .promptTokenDetails
            case "COMPLETION_TOKEN_DETAILS": .completionTokenDetails
            case "PROMPT_COST_DETAILS": .promptCostDetails
            case "COMPLETION_COST_DETAILS": .completionCostDetails
            case "PRICE_MODEL_ID": .priceModelId
            case "TAGS": .tags
            case "APP_PATH": .appPath
            case "ATTACHMENTS": .attachments
            case "THREAD_EVALUATION_TIME": .threadEvaluationTime
            case "IS_IN_DATASET": .isInDataset
            case "LAST_QUEUED_AT": .lastQueuedAt
            case "SHARE_URL": .shareUrl
            case "FEEDBACK_STATS": .feedbackStats
            case "LS_USER_ID": .lsUserId
            case "INSERTED_AT": .insertedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "ID"
        case .name: "NAME"
        case .runType: "RUN_TYPE"
        case .status: "STATUS"
        case .startTime: "START_TIME"
        case .endTime: "END_TIME"
        case .latencySeconds: "LATENCY_SECONDS"
        case .firstTokenTime: "FIRST_TOKEN_TIME"
        case .error: "ERROR"
        case .errorPreview: "ERROR_PREVIEW"
        case .extra: "EXTRA"
        case .metadata: "METADATA"
        case .events: "EVENTS"
        case .inputs: "INPUTS"
        case .inputsPreview: "INPUTS_PREVIEW"
        case .outputs: "OUTPUTS"
        case .outputsPreview: "OUTPUTS_PREVIEW"
        case .manifest: "MANIFEST"
        case .parentRunIds: "PARENT_RUN_IDS"
        case .projectId: "PROJECT_ID"
        case .traceId: "TRACE_ID"
        case .threadId: "THREAD_ID"
        case .dottedOrder: "DOTTED_ORDER"
        case .isRoot: "IS_ROOT"
        case .referenceExampleId: "REFERENCE_EXAMPLE_ID"
        case .referenceDatasetId: "REFERENCE_DATASET_ID"
        case .totalTokens: "TOTAL_TOKENS"
        case .promptTokens: "PROMPT_TOKENS"
        case .completionTokens: "COMPLETION_TOKENS"
        case .totalCost: "TOTAL_COST"
        case .promptCost: "PROMPT_COST"
        case .completionCost: "COMPLETION_COST"
        case .promptTokenDetails: "PROMPT_TOKEN_DETAILS"
        case .completionTokenDetails: "COMPLETION_TOKEN_DETAILS"
        case .promptCostDetails: "PROMPT_COST_DETAILS"
        case .completionCostDetails: "COMPLETION_COST_DETAILS"
        case .priceModelId: "PRICE_MODEL_ID"
        case .tags: "TAGS"
        case .appPath: "APP_PATH"
        case .attachments: "ATTACHMENTS"
        case .threadEvaluationTime: "THREAD_EVALUATION_TIME"
        case .isInDataset: "IS_IN_DATASET"
        case .lastQueuedAt: "LAST_QUEUED_AT"
        case .shareUrl: "SHARE_URL"
        case .feedbackStats: "FEEDBACK_STATS"
        case .lsUserId: "LS_USER_ID"
        case .insertedAt: "INSERTED_AT"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Traces.Query.RequestValues.CallAsFunction {
    public enum Selects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case name
        case runType
        case status
        case startTime
        case endTime
        case latencySeconds
        case firstTokenTime
        case error
        case errorPreview
        case extra
        case metadata
        case events
        case inputs
        case inputsPreview
        case outputs
        case outputsPreview
        case manifest
        case parentRunIds
        case projectId
        case traceId
        case threadId
        case dottedOrder
        case isRoot
        case referenceExampleId
        case referenceDatasetId
        case totalTokens
        case promptTokens
        case completionTokens
        case totalCost
        case promptCost
        case completionCost
        case promptTokenDetails
        case completionTokenDetails
        case promptCostDetails
        case completionCostDetails
        case priceModelId
        case tags
        case appPath
        case attachments
        case threadEvaluationTime
        case isInDataset
        case lastQueuedAt
        case shareUrl
        case feedbackStats
        case lsUserId
        case insertedAt
        case other(String)
    }
}
