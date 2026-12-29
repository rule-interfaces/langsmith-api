public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Public.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTraceResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Public.Runs.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Runs.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Public.Runs.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Public.Runs.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var selects: [LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction.Selects]?

        public init(selects: [LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction.Selects]? = nil) {
            self.selects = selects
        }
    }
}

extension LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction.Selects {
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
            case "INPUTS_PREVIEW": .inputsPreview
            case "OUTPUTS_PREVIEW": .outputsPreview
            case "PARENT_RUN_ID": .parentRunId
            case "PARENT_RUN_IDS": .parentRunIds
            case "PROJECT_ID": .projectId
            case "TRACE_ID": .traceId
            case "THREAD_ID": .threadId
            case "DOTTED_ORDER": .dottedOrder
            case "IS_ROOT": .isRoot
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
            case "THREAD_EVALUATION_TIME": .threadEvaluationTime
            case "FEEDBACK_STATS": .feedbackStats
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
        case .inputsPreview: "INPUTS_PREVIEW"
        case .outputsPreview: "OUTPUTS_PREVIEW"
        case .parentRunId: "PARENT_RUN_ID"
        case .parentRunIds: "PARENT_RUN_IDS"
        case .projectId: "PROJECT_ID"
        case .traceId: "TRACE_ID"
        case .threadId: "THREAD_ID"
        case .dottedOrder: "DOTTED_ORDER"
        case .isRoot: "IS_ROOT"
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
        case .threadEvaluationTime: "THREAD_EVALUATION_TIME"
        case .feedbackStats: "FEEDBACK_STATS"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction {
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
        case inputsPreview
        case outputsPreview
        case parentRunId
        case parentRunIds
        case projectId
        case traceId
        case threadId
        case dottedOrder
        case isRoot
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
        case threadEvaluationTime
        case feedbackStats
        case other(String)
    }
}
