public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartMetricScalar: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.CustomChartMetricScalar.TypeValue
        public var field: LangSmith.CustomChartMetricScalar.Field
        public var filter: String?

        public init(type: LangSmith.CustomChartMetricScalar.TypeValue, field: LangSmith.CustomChartMetricScalar.Field, filter: String? = nil) {
            self.type = type
            self.field = field
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartMetricScalar.TypeValue {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("sum")].contains(json) { return .sum(try String.coder.parse(json: json)) }
                if json.isString && [.string("max")].contains(json) { return .max(try String.coder.parse(json: json)) }
                if json.isString && [.string("min")].contains(json) { return .min(try String.coder.parse(json: json)) }
                if json.isString && [.string("avg")].contains(json) { return .avg(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sum(let value): try String.coder.json(value)
                case .max(let value): try String.coder.json(value)
                case .min(let value): try String.coder.json(value)
                case .avg(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartMetricScalar.Field {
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

extension LangSmith.CustomChartMetricScalar {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case sum(String)
        indirect case max(String)
        indirect case min(String)
        indirect case avg(String)
        case other(JSON)
    }
}

extension LangSmith.CustomChartMetricScalar {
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
