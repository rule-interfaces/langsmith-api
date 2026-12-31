public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsAlertRuleBase: Hashable, Sendable, JSON.Coded {
        public var aggregation: LangSmith.AlertsAlertRuleBase.Aggregation
        public var attribute: LangSmith.AlertsAlertRuleBase.Attribute
        public var description: String
        public var name: String
        public var `operator`: LangSmith.AlertsAlertRuleBase.Operator
        public var type: LangSmith.AlertsAlertRuleBase.TypeValue
        public var windowMinutes: Int64
        public var denominatorFilter: String?
        public var filter: String?
        public var id: String?
        public var threshold: Double?
        public var thresholdMultiplier: Double?
        public var thresholdWindowMinutes: Int64?

        public init(
            aggregation: LangSmith.AlertsAlertRuleBase.Aggregation,
            attribute: LangSmith.AlertsAlertRuleBase.Attribute,
            description: String,
            name: String,
            operator: LangSmith.AlertsAlertRuleBase.Operator,
            type: LangSmith.AlertsAlertRuleBase.TypeValue,
            windowMinutes: Int64,
            denominatorFilter: String? = nil,
            filter: String? = nil,
            id: String? = nil,
            threshold: Double? = nil,
            thresholdMultiplier: Double? = nil,
            thresholdWindowMinutes: Int64? = nil
        ) {
            self.aggregation = aggregation
            self.attribute = attribute
            self.description = description
            self.name = name
            self.`operator` = `operator`
            self.type = type
            self.windowMinutes = windowMinutes
            self.denominatorFilter = denominatorFilter
            self.filter = filter
            self.id = id
            self.threshold = threshold
            self.thresholdMultiplier = thresholdMultiplier
            self.thresholdWindowMinutes = thresholdWindowMinutes
        }
    }
}

extension LangSmith.AlertsAlertRuleBase.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "sum": .sum
            case "pct": .pct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .sum: "sum"
        case .pct: "pct"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRuleBase.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latency": .latency
            case "error_count": .errorCount
            case "feedback_score": .feedbackScore
            case "run_latency": .runLatency
            case "run_count": .runCount
            case "total_cost": .totalCost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latency: "latency"
        case .errorCount: "error_count"
        case .feedbackScore: "feedback_score"
        case .runLatency: "run_latency"
        case .runCount: "run_count"
        case .totalCost: "total_cost"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRuleBase.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRuleBase.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "change": .change
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .change: "change"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRuleBase {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case sum
        case pct
        case other(String)
    }
}

extension LangSmith.AlertsAlertRuleBase {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latency
        case errorCount
        case feedbackScore
        case runLatency
        case runCount
        case totalCost
        case other(String)
    }
}

extension LangSmith.AlertsAlertRuleBase {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case other(String)
    }
}

extension LangSmith.AlertsAlertRuleBase {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case change
        case other(String)
    }
}
