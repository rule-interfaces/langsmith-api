public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsAlertActionBase: Hashable, Sendable, JSON.Coded {
        public var config: String
        public var target: LangSmith.AlertsAlertActionBase.Target
        public var alertRuleId: String?
        public var id: String?

        public init(config: String, target: LangSmith.AlertsAlertActionBase.Target, alertRuleId: String? = nil, id: String? = nil) {
            self.config = config
            self.target = target
            self.alertRuleId = alertRuleId
            self.id = id
        }
    }
}

extension LangSmith.AlertsAlertActionBase.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pagerduty": .pagerduty
            case "webhook": .webhook
            case "dynatrace": .dynatrace
            case "slack": .slack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pagerduty: "pagerduty"
        case .webhook: "webhook"
        case .dynatrace: "dynatrace"
        case .slack: "slack"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertActionBase {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pagerduty
        case webhook
        case dynatrace
        case slack
        case other(String)
    }
}
