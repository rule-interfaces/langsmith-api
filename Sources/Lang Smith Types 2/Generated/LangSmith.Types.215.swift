public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesAlert: Hashable, Sendable, JSON.Coded {
        public var routingKey: String
        public var severity: LangSmith.RulesAlert.Severity?
        public var summary: String?
        public var type: String?

        public init(routingKey: String, severity: LangSmith.RulesAlert.Severity? = nil, summary: String? = nil, type: String? = nil) {
            self.routingKey = routingKey
            self.severity = severity
            self.summary = summary
            self.type = type
        }
    }
}

extension LangSmith.RulesAlert.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "WARNING": .warning
            case "ERROR": .error
            case "INFO": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .info: "INFO"
        case .other(let value): value
        }
    }
}

extension LangSmith.RulesAlert {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case warning
        case error
        case info
        case other(String)
    }
}
