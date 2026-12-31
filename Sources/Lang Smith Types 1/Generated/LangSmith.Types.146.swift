public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayPoliciesRateLimitUsage: Hashable, Sendable, JSON.Coded {
        public var metric: LangSmith.GatewayPoliciesRateLimitUsage.Metric?
        public var value: Int64?
        public var window: LangSmith.GatewayPoliciesRateLimitUsage.Window?

        public init(metric: LangSmith.GatewayPoliciesRateLimitUsage.Metric? = nil, value: Int64? = nil, window: LangSmith.GatewayPoliciesRateLimitUsage.Window? = nil) {
            self.metric = metric
            self.value = value
            self.window = window
        }
    }
}

extension LangSmith.GatewayPoliciesRateLimitUsage.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requests": .requests
            case "tokens": .tokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requests: "requests"
        case .tokens: "tokens"
        case .other(let value): value
        }
    }
}

extension LangSmith.GatewayPoliciesRateLimitUsage.Window {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minute": .minute
            case "hour": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minute: "minute"
        case .hour: "hour"
        case .other(let value): value
        }
    }
}

extension LangSmith.GatewayPoliciesRateLimitUsage {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requests
        case tokens
        case other(String)
    }
}

extension LangSmith.GatewayPoliciesRateLimitUsage {
    public enum Window: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case other(String)
    }
}
