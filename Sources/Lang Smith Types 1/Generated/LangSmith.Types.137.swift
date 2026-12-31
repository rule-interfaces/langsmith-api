public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsAlertRule: Hashable, Sendable, JSON.Coded {
        public var aggregation: LangSmith.AlertsAlertRule.Aggregation
        public var attribute: LangSmith.AlertsAlertRule.Attribute
        public var description: String
        public var name: String
        public var `operator`: LangSmith.AlertsAlertRule.Operator
        public var type: LangSmith.AlertsAlertRule.TypeValue
        public var windowMinutes: Int64
        public var backfillStatus: LangSmith.AlertsAlertRule.BackfillStatus?
        public var createdAt: String?
        public var denominatorFilter: String?
        public var filter: String?
        public var historyReadyAt: String?
        public var historyStartedAt: String?
        public var id: String?
        public var mutedUntil: String?
        public var sessionId: String?
        public var sessionName: String?
        public var status: LangSmith.AlertsAlertRule.Status?
        public var threshold: Double?
        public var thresholdMultiplier: Double?
        public var thresholdWindowMinutes: Int64?
        public var updatedAt: String?

        public init(
            aggregation: LangSmith.AlertsAlertRule.Aggregation,
            attribute: LangSmith.AlertsAlertRule.Attribute,
            description: String,
            name: String,
            operator: LangSmith.AlertsAlertRule.Operator,
            type: LangSmith.AlertsAlertRule.TypeValue,
            windowMinutes: Int64,
            backfillStatus: LangSmith.AlertsAlertRule.BackfillStatus? = nil,
            createdAt: String? = nil,
            denominatorFilter: String? = nil,
            filter: String? = nil,
            historyReadyAt: String? = nil,
            historyStartedAt: String? = nil,
            id: String? = nil,
            mutedUntil: String? = nil,
            sessionId: String? = nil,
            sessionName: String? = nil,
            status: LangSmith.AlertsAlertRule.Status? = nil,
            threshold: Double? = nil,
            thresholdMultiplier: Double? = nil,
            thresholdWindowMinutes: Int64? = nil,
            updatedAt: String? = nil
        ) {
            self.aggregation = aggregation
            self.attribute = attribute
            self.description = description
            self.name = name
            self.`operator` = `operator`
            self.type = type
            self.windowMinutes = windowMinutes
            self.backfillStatus = backfillStatus
            self.createdAt = createdAt
            self.denominatorFilter = denominatorFilter
            self.filter = filter
            self.historyReadyAt = historyReadyAt
            self.historyStartedAt = historyStartedAt
            self.id = id
            self.mutedUntil = mutedUntil
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.status = status
            self.threshold = threshold
            self.thresholdMultiplier = thresholdMultiplier
            self.thresholdWindowMinutes = thresholdWindowMinutes
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.AlertsAlertRule.Aggregation {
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

extension LangSmith.AlertsAlertRule.Attribute {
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

extension LangSmith.AlertsAlertRule.BackfillStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRule.Operator {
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

extension LangSmith.AlertsAlertRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "muted": .muted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .muted: "muted"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertsAlertRule.TypeValue {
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

extension LangSmith.AlertsAlertRule {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case sum
        case pct
        case other(String)
    }
}

extension LangSmith.AlertsAlertRule {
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

extension LangSmith.AlertsAlertRule {
    public enum BackfillStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case failed
        case other(String)
    }
}

extension LangSmith.AlertsAlertRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case other(String)
    }
}

extension LangSmith.AlertsAlertRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case muted
        case other(String)
    }
}

extension LangSmith.AlertsAlertRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case change
        case other(String)
    }
}
