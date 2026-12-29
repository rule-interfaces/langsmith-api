public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartSeriesOutput: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: LangSmith.CustomChartSeriesOutput.Id
        public var metadata: JSON?
        public var filters: LangSmith.CustomChartSeriesFilters?
        public var metric: LangSmith.CustomChartSeriesOutput.Metric?
        public var projectMetric: LangSmith.CustomChartSeriesOutput.ProjectMetric?
        public var feedbackKey: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metricDefinition: LangSmith.CustomChartSeriesOutput.MetricDefinition?
        public var groupByDefinitions: [LangSmith.CustomChartSeriesOutput.GroupByDefinitions]?
        public var filterDefinition: LangSmith.CustomChartSeriesOutput.FilterDefinition?
        public var groupBy: LangSmith.RunStatsGroupBySeriesResponse?

        public init(
            name: String,
            id: LangSmith.CustomChartSeriesOutput.Id,
            metadata: JSON? = nil,
            filters: LangSmith.CustomChartSeriesFilters? = nil,
            metric: LangSmith.CustomChartSeriesOutput.Metric? = nil,
            projectMetric: LangSmith.CustomChartSeriesOutput.ProjectMetric? = nil,
            feedbackKey: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metricDefinition: LangSmith.CustomChartSeriesOutput.MetricDefinition? = nil,
            groupByDefinitions: [LangSmith.CustomChartSeriesOutput.GroupByDefinitions]? = nil,
            filterDefinition: LangSmith.CustomChartSeriesOutput.FilterDefinition? = nil,
            groupBy: LangSmith.RunStatsGroupBySeriesResponse? = nil
        ) {
            self.name = name
            self.id = id
            self.metadata = metadata
            self.filters = filters
            self.metric = metric
            self.projectMetric = projectMetric
            self.feedbackKey = feedbackKey
            self.workspaceId = workspaceId
            self.metricDefinition = metricDefinition
            self.groupByDefinitions = groupByDefinitions
            self.filterDefinition = filterDefinition
            self.groupBy = groupBy
        }
    }
}

extension LangSmith.CustomChartSeriesOutput.Metric {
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
            case "feedback": .feedback
            case "feedback_score_avg": .feedbackScoreAvg
            case "feedback_values": .feedbackValues
            case "total_cost": .totalCost
            case "prompt_cost": .promptCost
            case "completion_cost": .completionCost
            case "error_rate": .errorRate
            case "streaming_rate": .streamingRate
            case "cost_p50": .costP50
            case "cost_p99": .costP99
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
        case .feedback: "feedback"
        case .feedbackScoreAvg: "feedback_score_avg"
        case .feedbackValues: "feedback_values"
        case .totalCost: "total_cost"
        case .promptCost: "prompt_cost"
        case .completionCost: "completion_cost"
        case .errorRate: "error_rate"
        case .streamingRate: "streaming_rate"
        case .costP50: "cost_p50"
        case .costP99: "cost_p99"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomChartSeriesOutput.ProjectMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "memory_usage": .memoryUsage
            case "cpu_usage": .cpuUsage
            case "disk_usage": .diskUsage
            case "restart_count": .restartCount
            case "replica_count": .replicaCount
            case "worker_count": .workerCount
            case "lg_run_count": .lgRunCount
            case "responses_per_second": .responsesPerSecond
            case "error_responses_per_second": .errorResponsesPerSecond
            case "p95_latency": .p95Latency
            case "run_queue_wait_time": .runQueueWaitTime
            case "startable_runs_wait_max_by_priority": .startableRunsWaitMaxByPriority
            case "startable_runs_by_priority": .startableRunsByPriority
            case "running_runs_by_priority": .runningRunsByPriority
            case "out_of_memory_restarts": .outOfMemoryRestarts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memoryUsage: "memory_usage"
        case .cpuUsage: "cpu_usage"
        case .diskUsage: "disk_usage"
        case .restartCount: "restart_count"
        case .replicaCount: "replica_count"
        case .workerCount: "worker_count"
        case .lgRunCount: "lg_run_count"
        case .responsesPerSecond: "responses_per_second"
        case .errorResponsesPerSecond: "error_responses_per_second"
        case .p95Latency: "p95_latency"
        case .runQueueWaitTime: "run_queue_wait_time"
        case .startableRunsWaitMaxByPriority: "startable_runs_wait_max_by_priority"
        case .startableRunsByPriority: "startable_runs_by_priority"
        case .runningRunsByPriority: "running_runs_by_priority"
        case .outOfMemoryRestarts: "out_of_memory_restarts"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomChartSeriesOutput.MetricDefinition {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("percentile") && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricPercentile(try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("count") && json["entity"] == .string("feedback") {
                    return .customChartFeedbackCountMetric(try LangSmith.CustomChartFeedbackCountMetric.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricScalar(try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("percentile") { return .customChartMetricPercentile(try LangSmith.CustomChartMetricPercentile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ratio") { return .customChartMetricRatioOutput(try LangSmith.CustomChartMetricRatioOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("count") { return .customChartMetricCount(try LangSmith.CustomChartMetricCount.coder.parse(json: json)) }
                if json.isObject && LangSmith.has(json, ["type", "field"]) { return .customChartMetricScalar(try LangSmith.CustomChartMetricScalar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartFeedbackCountMetric(let value): try LangSmith.CustomChartFeedbackCountMetric.coder.json(value)
                case .customChartMetricCount(let value): try LangSmith.CustomChartMetricCount.coder.json(value)
                case .customChartFeedbackScoreMetricScalar(let value): try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.json(value)
                case .customChartMetricScalar(let value): try LangSmith.CustomChartMetricScalar.coder.json(value)
                case .customChartFeedbackScoreMetricPercentile(let value): try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.json(value)
                case .customChartMetricPercentile(let value): try LangSmith.CustomChartMetricPercentile.coder.json(value)
                case .customChartMetricRatioOutput(let value): try LangSmith.CustomChartMetricRatioOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartSeriesOutput.GroupByDefinitions {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["attribute", "path"]) { return .customChartGroupByComplex(try LangSmith.CustomChartGroupByComplex.coder.parse(json: json)) }
                if json.isObject && LangSmith.has(json, ["attribute"]) { return .customChartGroupByPlain(try LangSmith.CustomChartGroupByPlain.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartGroupByPlain(let value): try LangSmith.CustomChartGroupByPlain.coder.json(value)
                case .customChartGroupByComplex(let value): try LangSmith.CustomChartGroupByComplex.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartSeriesOutput.FilterDefinition {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source_type"] == .string("tracing_project") {
                    return .customChartFilterByTracingProject(try LangSmith.CustomChartFilterByTracingProject.coder.parse(json: json))
                }
                if json.isObject && json["source_type"] == .string("dataset") { return .customChartFilterByDataset(try LangSmith.CustomChartFilterByDataset.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartFilterByTracingProject(let value): try LangSmith.CustomChartFilterByTracingProject.coder.json(value)
                case .customChartFilterByDataset(let value): try LangSmith.CustomChartFilterByDataset.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartSeriesOutput.Id {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .uuid(try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuid(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case feedback
        case feedbackScoreAvg
        case feedbackValues
        case totalCost
        case promptCost
        case completionCost
        case errorRate
        case streamingRate
        case costP50
        case costP99
        case other(String)
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum ProjectMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memoryUsage
        case cpuUsage
        case diskUsage
        case restartCount
        case replicaCount
        case workerCount
        case lgRunCount
        case responsesPerSecond
        case errorResponsesPerSecond
        case p95Latency
        case runQueueWaitTime
        case startableRunsWaitMaxByPriority
        case startableRunsByPriority
        case runningRunsByPriority
        case outOfMemoryRestarts
        case other(String)
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum MetricDefinition: Hashable, Sendable, JSON.Coded {
        indirect case customChartFeedbackCountMetric(LangSmith.CustomChartFeedbackCountMetric)
        indirect case customChartMetricCount(LangSmith.CustomChartMetricCount)
        indirect case customChartFeedbackScoreMetricScalar(LangSmith.CustomChartFeedbackScoreMetricScalar)
        indirect case customChartMetricScalar(LangSmith.CustomChartMetricScalar)
        indirect case customChartFeedbackScoreMetricPercentile(LangSmith.CustomChartFeedbackScoreMetricPercentile)
        indirect case customChartMetricPercentile(LangSmith.CustomChartMetricPercentile)
        indirect case customChartMetricRatioOutput(LangSmith.CustomChartMetricRatioOutput)
        case other(JSON)
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum GroupByDefinitions: Hashable, Sendable, JSON.Coded {
        indirect case customChartGroupByPlain(LangSmith.CustomChartGroupByPlain)
        indirect case customChartGroupByComplex(LangSmith.CustomChartGroupByComplex)
        case other(JSON)
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum FilterDefinition: Hashable, Sendable, JSON.Coded {
        indirect case customChartFilterByTracingProject(LangSmith.CustomChartFilterByTracingProject)
        indirect case customChartFilterByDataset(LangSmith.CustomChartFilterByDataset)
        case other(JSON)
    }
}

extension LangSmith.CustomChartSeriesOutput {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        indirect case text(String)
        case other(JSON)
    }
}
