public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartMetricPercentile: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.CustomChartMetricPercentile.TypeValue
        public var field: LangSmith.CustomChartMetricPercentile.Field
        public var params: LangSmith.CustomChartMetricPercentileParams
        public var filter: String?

        public init(field: LangSmith.CustomChartMetricPercentile.Field, params: LangSmith.CustomChartMetricPercentileParams, filter: String? = nil) {
            self.field = field
            self.params = params
            self.filter = filter
            self.type = .percentile
        }

        private init(type: LangSmith.CustomChartMetricPercentile.TypeValue, field: LangSmith.CustomChartMetricPercentile.Field, params: LangSmith.CustomChartMetricPercentileParams, filter: String?) {
            self.type = type
            self.field = field
            self.params = params
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartMetricPercentile.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartMetricPercentile.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latency_seconds": .latencySeconds
            case "first_token_seconds": .firstTokenSeconds
            case "total_tokens": .totalTokens
            case "prompt_tokens": .promptTokens
            case "completion_tokens": .completionTokens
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
            case "total_cost": .totalCost
            case "prompt_cost": .promptCost
            case "completion_cost": .completionCost
            case "feedback_score": .feedbackScore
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
        case .totalCost: "total_cost"
        case .promptCost: "prompt_cost"
        case .completionCost: "completion_cost"
        case .feedbackScore: "feedback_score"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomChartMetricPercentile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentile
    }
}

extension LangSmith.CustomChartMetricPercentile {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latencySeconds
        case firstTokenSeconds
        case totalTokens
        case promptTokens
        case completionTokens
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
        case totalCost
        case promptCost
        case completionCost
        case feedbackScore
        case other(String)
    }
}
