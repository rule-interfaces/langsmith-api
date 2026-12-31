public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsAlertAction: Hashable, Sendable, JSON.Coded {
        public var config: String
        public var target: LangSmith.AlertsAlertAction.Target
        public var alertRuleId: String?
        public var createdAt: String?
        public var id: String?
        public var isSuspended: Bool?
        public var suspendedAt: String?
        public var suspendedReason: String?
        public var suspendedStatusCode: Int64?
        public var updatedAt: String?

        public init(
            config: String,
            target: LangSmith.AlertsAlertAction.Target,
            alertRuleId: String? = nil,
            createdAt: String? = nil,
            id: String? = nil,
            isSuspended: Bool? = nil,
            suspendedAt: String? = nil,
            suspendedReason: String? = nil,
            suspendedStatusCode: Int64? = nil,
            updatedAt: String? = nil
        ) {
            self.config = config
            self.target = target
            self.alertRuleId = alertRuleId
            self.createdAt = createdAt
            self.id = id
            self.isSuspended = isSuspended
            self.suspendedAt = suspendedAt
            self.suspendedReason = suspendedReason
            self.suspendedStatusCode = suspendedStatusCode
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.AlertsAlertAction.Target {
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

extension LangSmith.AlertsAlertAction {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pagerduty
        case webhook
        case dynatrace
        case slack
        case other(String)
    }
}
