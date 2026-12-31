public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunsanalyticsMetricDefinition: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.RunsanalyticsMetricDefinition.TypeValue
        public var denominator: LangSmith.RunsanalyticsScalarMetricDefinition?
        public var entity: LangSmith.RunsanalyticsMetricDefinition.Entity?
        public var field: LangSmith.RunsanalyticsMetricDefinition.Field?
        public var numerator: LangSmith.RunsanalyticsScalarMetricDefinition?
        public var params: LangSmith.RunsanalyticsMetricParams?

        public init(
            type: LangSmith.RunsanalyticsMetricDefinition.TypeValue,
            denominator: LangSmith.RunsanalyticsScalarMetricDefinition? = nil,
            entity: LangSmith.RunsanalyticsMetricDefinition.Entity? = nil,
            field: LangSmith.RunsanalyticsMetricDefinition.Field? = nil,
            numerator: LangSmith.RunsanalyticsScalarMetricDefinition? = nil,
            params: LangSmith.RunsanalyticsMetricParams? = nil
        ) {
            self.type = type
            self.denominator = denominator
            self.entity = entity
            self.field = field
            self.numerator = numerator
            self.params = params
        }
    }
}

extension LangSmith.RunsanalyticsMetricDefinition.Entity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "run": .run
            case "feedback": .feedback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .run: "run"
        case .feedback: "feedback"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunsanalyticsMetricDefinition.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latency_seconds": .latencySeconds
            case "first_token_seconds": .firstTokenSeconds
            case "total_tokens": .totalTokens
            case "prompt_tokens": .promptTokens
            case "completion_tokens": .completionTokens
            case "total_cost": .totalCost
            case "prompt_cost": .promptCost
            case "completion_cost": .completionCost
            case "feedback_score": .feedbackScore
            case "prompt_token_details.cache_creation": .promptTokenDetailsCacheCreation
            case "prompt_token_details.cache_read": .promptTokenDetailsCacheRead
            case "prompt_token_details.ephemeral_1h_input_tokens": .promptTokenDetailsEphemeral1HInputTokens
            case "prompt_token_details.ephemeral_5m_input_tokens": .promptTokenDetailsEphemeral5MInputTokens
            case "prompt_token_details.audio": .promptTokenDetailsAudio
            case "prompt_token_details.image": .promptTokenDetailsImage
            case "prompt_token_details.video": .promptTokenDetailsVideo
            case "completion_token_details.reasoning": .completionTokenDetailsReasoning
            case "completion_token_details.audio": .completionTokenDetailsAudio
            case "completion_token_details.image": .completionTokenDetailsImage
            case "completion_token_details.video": .completionTokenDetailsVideo
            case "prompt_cost_details.cache_creation": .promptCostDetailsCacheCreation
            case "prompt_cost_details.cache_read": .promptCostDetailsCacheRead
            case "prompt_cost_details.ephemeral_1h_input_tokens": .promptCostDetailsEphemeral1HInputTokens
            case "prompt_cost_details.ephemeral_5m_input_tokens": .promptCostDetailsEphemeral5MInputTokens
            case "prompt_cost_details.audio": .promptCostDetailsAudio
            case "prompt_cost_details.image": .promptCostDetailsImage
            case "prompt_cost_details.video": .promptCostDetailsVideo
            case "completion_cost_details.reasoning": .completionCostDetailsReasoning
            case "completion_cost_details.audio": .completionCostDetailsAudio
            case "completion_cost_details.image": .completionCostDetailsImage
            case "completion_cost_details.video": .completionCostDetailsVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latencySeconds: "latency_seconds"
        case .firstTokenSeconds: "first_token_seconds"
        case .totalTokens: "total_tokens"
        case .promptTokens: "prompt_tokens"
        case .completionTokens: "completion_tokens"
        case .totalCost: "total_cost"
        case .promptCost: "prompt_cost"
        case .completionCost: "completion_cost"
        case .feedbackScore: "feedback_score"
        case .promptTokenDetailsCacheCreation: "prompt_token_details.cache_creation"
        case .promptTokenDetailsCacheRead: "prompt_token_details.cache_read"
        case .promptTokenDetailsEphemeral1HInputTokens: "prompt_token_details.ephemeral_1h_input_tokens"
        case .promptTokenDetailsEphemeral5MInputTokens: "prompt_token_details.ephemeral_5m_input_tokens"
        case .promptTokenDetailsAudio: "prompt_token_details.audio"
        case .promptTokenDetailsImage: "prompt_token_details.image"
        case .promptTokenDetailsVideo: "prompt_token_details.video"
        case .completionTokenDetailsReasoning: "completion_token_details.reasoning"
        case .completionTokenDetailsAudio: "completion_token_details.audio"
        case .completionTokenDetailsImage: "completion_token_details.image"
        case .completionTokenDetailsVideo: "completion_token_details.video"
        case .promptCostDetailsCacheCreation: "prompt_cost_details.cache_creation"
        case .promptCostDetailsCacheRead: "prompt_cost_details.cache_read"
        case .promptCostDetailsEphemeral1HInputTokens: "prompt_cost_details.ephemeral_1h_input_tokens"
        case .promptCostDetailsEphemeral5MInputTokens: "prompt_cost_details.ephemeral_5m_input_tokens"
        case .promptCostDetailsAudio: "prompt_cost_details.audio"
        case .promptCostDetailsImage: "prompt_cost_details.image"
        case .promptCostDetailsVideo: "prompt_cost_details.video"
        case .completionCostDetailsReasoning: "completion_cost_details.reasoning"
        case .completionCostDetailsAudio: "completion_cost_details.audio"
        case .completionCostDetailsImage: "completion_cost_details.image"
        case .completionCostDetailsVideo: "completion_cost_details.video"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunsanalyticsMetricDefinition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "sum": .sum
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "percentile": .percentile
            case "ratio": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .sum: "sum"
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .percentile: "percentile"
        case .ratio: "ratio"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunsanalyticsMetricDefinition {
    public enum Entity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case feedback
        case other(String)
    }
}

extension LangSmith.RunsanalyticsMetricDefinition {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latencySeconds
        case firstTokenSeconds
        case totalTokens
        case promptTokens
        case completionTokens
        case totalCost
        case promptCost
        case completionCost
        case feedbackScore
        case promptTokenDetailsCacheCreation
        case promptTokenDetailsCacheRead
        case promptTokenDetailsEphemeral1HInputTokens
        case promptTokenDetailsEphemeral5MInputTokens
        case promptTokenDetailsAudio
        case promptTokenDetailsImage
        case promptTokenDetailsVideo
        case completionTokenDetailsReasoning
        case completionTokenDetailsAudio
        case completionTokenDetailsImage
        case completionTokenDetailsVideo
        case promptCostDetailsCacheCreation
        case promptCostDetailsCacheRead
        case promptCostDetailsEphemeral1HInputTokens
        case promptCostDetailsEphemeral5MInputTokens
        case promptCostDetailsAudio
        case promptCostDetailsImage
        case promptCostDetailsVideo
        case completionCostDetailsReasoning
        case completionCostDetailsAudio
        case completionCostDetailsImage
        case completionCostDetailsVideo
        case other(String)
    }
}

extension LangSmith.RunsanalyticsMetricDefinition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case sum
        case avg
        case min
        case max
        case percentile
        case ratio
        case other(String)
    }
}
