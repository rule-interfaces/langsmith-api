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

extension LangSmithContracts.API.V2.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadStatsResponseBody
            func get(threadId: String, _ query: LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadsQuerySingleThreadStatsResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Stats: HTTP.Interface {}

extension LangSmithContracts.API.V2.Threads.Stats.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/threads/stats"
        HTTP.Body.json(LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/threads"
        \.threadId
        "stats"
        HTTP.Query.form(LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Stats {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var select: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction.Select]
        public var filter: String?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stride: LangSmith.QueryStrideRequestBody?
        public var threadFilter: String?
        public var traceFilter: String?
        public var treeFilter: String?

        public init(
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            select: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction.Select],
            filter: String? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stride: LangSmith.QueryStrideRequestBody? = nil,
            threadFilter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil
        ) {
            self.projectId = projectId
            self.select = select
            self.filter = filter
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.stride = stride
            self.threadFilter = threadFilter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var selects: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery.Selects]
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var filter: String?

        public init(selects: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery.Selects], sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, filter: String? = nil) {
            self.selects = selects
            self.sessionId = sessionId
            self.filter = filter
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction.Select {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THREAD_COUNT": .threadCount
            case "TRACE_COUNT": .traceCount
            case "TOTAL_TOKENS": .totalTokens
            case "TOTAL_COST": .totalCost
            case "ERROR_RATE": .errorRate
            case "STREAMING_RATE": .streamingRate
            case "LATENCY_P50": .latencyP50
            case "LATENCY_P99": .latencyP99
            case "MEDIAN_TOKENS": .medianTokens
            case "FIRST_TOKEN_P50": .firstTokenP50
            case "FIRST_TOKEN_P99": .firstTokenP99
            case "PROMPT_TOKENS": .promptTokens
            case "COMPLETION_TOKENS": .completionTokens
            case "PROMPT_COST": .promptCost
            case "COMPLETION_COST": .completionCost
            case "PROMPT_TOKEN_DETAILS": .promptTokenDetails
            case "COMPLETION_TOKEN_DETAILS": .completionTokenDetails
            case "PROMPT_COST_DETAILS": .promptCostDetails
            case "COMPLETION_COST_DETAILS": .completionCostDetails
            case "THREAD_FEEDBACK_STATS": .threadFeedbackStats
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threadCount: "THREAD_COUNT"
        case .traceCount: "TRACE_COUNT"
        case .totalTokens: "TOTAL_TOKENS"
        case .totalCost: "TOTAL_COST"
        case .errorRate: "ERROR_RATE"
        case .streamingRate: "STREAMING_RATE"
        case .latencyP50: "LATENCY_P50"
        case .latencyP99: "LATENCY_P99"
        case .medianTokens: "MEDIAN_TOKENS"
        case .firstTokenP50: "FIRST_TOKEN_P50"
        case .firstTokenP99: "FIRST_TOKEN_P99"
        case .promptTokens: "PROMPT_TOKENS"
        case .completionTokens: "COMPLETION_TOKENS"
        case .promptCost: "PROMPT_COST"
        case .completionCost: "COMPLETION_COST"
        case .promptTokenDetails: "PROMPT_TOKEN_DETAILS"
        case .completionTokenDetails: "COMPLETION_TOKEN_DETAILS"
        case .promptCostDetails: "PROMPT_COST_DETAILS"
        case .completionCostDetails: "COMPLETION_COST_DETAILS"
        case .threadFeedbackStats: "THREAD_FEEDBACK_STATS"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction {
    public enum Select: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threadCount
        case traceCount
        case totalTokens
        case totalCost
        case errorRate
        case streamingRate
        case latencyP50
        case latencyP99
        case medianTokens
        case firstTokenP50
        case firstTokenP99
        case promptTokens
        case completionTokens
        case promptCost
        case completionCost
        case promptTokenDetails
        case completionTokenDetails
        case promptCostDetails
        case completionCostDetails
        case threadFeedbackStats
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery.Selects {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Threads.Stats.RequestValues.GetQuery {
    public enum Selects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case turns = "TURNS"
        case firstStartTime = "FIRST_START_TIME"
        case lastStartTime = "LAST_START_TIME"
        case lastEndTime = "LAST_END_TIME"
        case latencyP50 = "LATENCY_P50"
        case latencyP99 = "LATENCY_P99"
        case promptTokens = "PROMPT_TOKENS"
        case promptCost = "PROMPT_COST"
        case completionTokens = "COMPLETION_TOKENS"
        case completionCost = "COMPLETION_COST"
        case totalTokens = "TOTAL_TOKENS"
        case totalCost = "TOTAL_COST"
        case promptTokenDetails = "PROMPT_TOKEN_DETAILS"
        case completionTokenDetails = "COMPLETION_TOKEN_DETAILS"
        case promptCostDetails = "PROMPT_COST_DETAILS"
        case completionCostDetails = "COMPLETION_COST_DETAILS"
        case feedbackStats = "FEEDBACK_STATS"
    }
}
