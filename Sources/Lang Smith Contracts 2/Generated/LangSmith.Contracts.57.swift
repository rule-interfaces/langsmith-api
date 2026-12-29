public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public.Datasets.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.RunStats
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/runs/stats"
        HTTP.Body.json(LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runType: LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.RunType?
        public var session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var referenceExample: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var executionOrder: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Bool?
        public var query: String?
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var isRoot: Bool?
        public var dataSourceType: LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.DataSourceType?
        public var skipPagination: Bool?
        public var searchFilter: String?
        public var useExperimentalSearch: Bool?
        public var groupBy: LangSmith.RunStatsGroupBy?
        public var groups: [String?]?
        public var select: [LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.Select]?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var includeDetails: Bool?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runType: LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.RunType? = nil,
            session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            referenceExample: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            executionOrder: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Bool? = nil,
            query: String? = nil,
            filter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil,
            isRoot: Bool? = nil,
            dataSourceType: LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.DataSourceType? = nil,
            skipPagination: Bool? = nil,
            searchFilter: String? = nil,
            useExperimentalSearch: Bool? = nil,
            groupBy: LangSmith.RunStatsGroupBy? = nil,
            groups: [String?]? = nil,
            select: [LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.Select]? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            includeDetails: Bool? = nil
        ) {
            self.id = id
            self.trace = trace
            self.parentRun = parentRun
            self.runType = runType
            self.session = session
            self.referenceExample = referenceExample
            self.executionOrder = executionOrder
            self.startTime = startTime
            self.endTime = endTime
            self.error = error
            self.query = query
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.isRoot = isRoot
            self.dataSourceType = dataSourceType
            self.skipPagination = skipPagination
            self.searchFilter = searchFilter
            self.useExperimentalSearch = useExperimentalSearch
            self.groupBy = groupBy
            self.groups = groups
            self.select = select
            self.referenceDatasetId = referenceDatasetId
            self.includeDetails = includeDetails
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool": .tool
            case "chain": .chain
            case "llm": .llm
            case "retriever": .retriever
            case "embedding": .embedding
            case "prompt": .prompt
            case "parser": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "tool"
        case .chain: "chain"
        case .llm: "llm"
        case .retriever: "retriever"
        case .embedding: "embedding"
        case .prompt: "prompt"
        case .parser: "parser"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.DataSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "historical": .historical
            case "lite": .lite
            case "root_lite": .rootLite
            case "runs_feedbacks_rmt_wide": .runsFeedbacksRmtWide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .historical: "historical"
        case .lite: "lite"
        case .rootLite: "root_lite"
        case .runsFeedbacksRmtWide: "runs_feedbacks_rmt_wide"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction.Select {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "run_count": .runCount
            case "latency_p50": .latencyP50
            case "latency_p99": .latencyP99
            case "latency_avg": .latencyAvg
            case "first_token_p50": .firstTokenP50
            case "first_token_p99": .firstTokenP99
            case "total_tokens": .totalTokens
            case "prompt_tokens": .promptTokens
            case "completion_tokens": .completionTokens
            case "median_tokens": .medianTokens
            case "completion_tokens_p50": .completionTokensP50
            case "prompt_tokens_p50": .promptTokensP50
            case "tokens_p99": .tokensP99
            case "completion_tokens_p99": .completionTokensP99
            case "prompt_tokens_p99": .promptTokensP99
            case "last_run_start_time": .lastRunStartTime
            case "feedback_stats": .feedbackStats
            case "thread_feedback_stats": .threadFeedbackStats
            case "run_facets": .runFacets
            case "error_rate": .errorRate
            case "streaming_rate": .streamingRate
            case "total_cost": .totalCost
            case "prompt_cost": .promptCost
            case "completion_cost": .completionCost
            case "cost_p50": .costP50
            case "cost_p99": .costP99
            case "session_feedback_stats": .sessionFeedbackStats
            case "all_run_stats": .allRunStats
            case "all_token_stats": .allTokenStats
            case "group_count": .groupCount
            case "prompt_token_details": .promptTokenDetails
            case "completion_token_details": .completionTokenDetails
            case "prompt_cost_details": .promptCostDetails
            case "completion_cost_details": .completionCostDetails
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runCount: "run_count"
        case .latencyP50: "latency_p50"
        case .latencyP99: "latency_p99"
        case .latencyAvg: "latency_avg"
        case .firstTokenP50: "first_token_p50"
        case .firstTokenP99: "first_token_p99"
        case .totalTokens: "total_tokens"
        case .promptTokens: "prompt_tokens"
        case .completionTokens: "completion_tokens"
        case .medianTokens: "median_tokens"
        case .completionTokensP50: "completion_tokens_p50"
        case .promptTokensP50: "prompt_tokens_p50"
        case .tokensP99: "tokens_p99"
        case .completionTokensP99: "completion_tokens_p99"
        case .promptTokensP99: "prompt_tokens_p99"
        case .lastRunStartTime: "last_run_start_time"
        case .feedbackStats: "feedback_stats"
        case .threadFeedbackStats: "thread_feedback_stats"
        case .runFacets: "run_facets"
        case .errorRate: "error_rate"
        case .streamingRate: "streaming_rate"
        case .totalCost: "total_cost"
        case .promptCost: "prompt_cost"
        case .completionCost: "completion_cost"
        case .costP50: "cost_p50"
        case .costP99: "cost_p99"
        case .sessionFeedbackStats: "session_feedback_stats"
        case .allRunStats: "all_run_stats"
        case .allTokenStats: "all_token_stats"
        case .groupCount: "group_count"
        case .promptTokenDetails: "prompt_token_details"
        case .completionTokenDetails: "completion_token_details"
        case .promptCostDetails: "prompt_cost_details"
        case .completionCostDetails: "completion_cost_details"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tool
        case chain
        case llm
        case retriever
        case embedding
        case prompt
        case parser
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case historical
        case lite
        case rootLite
        case runsFeedbacksRmtWide
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Stats.RequestValues.CallAsFunction {
    public enum Select: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCount
        case latencyP50
        case latencyP99
        case latencyAvg
        case firstTokenP50
        case firstTokenP99
        case totalTokens
        case promptTokens
        case completionTokens
        case medianTokens
        case completionTokensP50
        case promptTokensP50
        case tokensP99
        case completionTokensP99
        case promptTokensP99
        case lastRunStartTime
        case feedbackStats
        case threadFeedbackStats
        case runFacets
        case errorRate
        case streamingRate
        case totalCost
        case promptCost
        case completionCost
        case costP50
        case costP99
        case sessionFeedbackStats
        case allRunStats
        case allTokenStats
        case groupCount
        case promptTokenDetails
        case completionTokenDetails
        case promptCostDetails
        case completionCostDetails
        case other(String)
    }
}
