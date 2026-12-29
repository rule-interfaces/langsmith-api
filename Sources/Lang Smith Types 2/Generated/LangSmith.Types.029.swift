public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunRulesPagerdutyAlert: Hashable, Sendable, JSON.Coded {
        public var routingKey: String
        public var type: String?
        public var summary: String?
        public var severity: LangSmith.RunRulesPagerdutyAlert.Severity?

        public init(routingKey: String, type: String? = nil, summary: String? = nil, severity: LangSmith.RunRulesPagerdutyAlert.Severity? = nil) {
            self.routingKey = routingKey
            self.type = type
            self.summary = summary
            self.severity = severity
        }
    }
}

extension LangSmith.RunRulesPagerdutyAlert.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "warning": .warning
            case "error": .error
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .warning: "warning"
        case .error: "error"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunRulesPagerdutyAlert {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case warning
        case error
        case info
        case other(String)
    }
}
