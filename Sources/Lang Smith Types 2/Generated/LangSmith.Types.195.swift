public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct SessionFeedbackStat: Hashable, Sendable, JSON.Coded {
        public var n: Int64
        public var errors: Int64
        public var values: [String: Int64]
        public var type: LangSmith.SessionFeedbackStat.TypeValue
        public var containsThreadFeedback: Bool
        public var avg: Double?
        public var median: Double?
        public var stdev: Double?
        public var min: Double?
        public var max: Double?

        public init(
            n: Int64,
            errors: Int64,
            values: [String: Int64],
            type: LangSmith.SessionFeedbackStat.TypeValue,
            containsThreadFeedback: Bool,
            avg: Double? = nil,
            median: Double? = nil,
            stdev: Double? = nil,
            min: Double? = nil,
            max: Double? = nil
        ) {
            self.n = n
            self.errors = errors
            self.values = values
            self.type = type
            self.containsThreadFeedback = containsThreadFeedback
            self.avg = avg
            self.median = median
            self.stdev = stdev
            self.min = min
            self.max = max
        }
    }
}

extension LangSmith.SessionFeedbackStat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIMARY": .primary
            case "COMPOSITE": .composite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "PRIMARY"
        case .composite: "COMPOSITE"
        case .other(let value): value
        }
    }
}

extension LangSmith.SessionFeedbackStat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case composite
        case other(String)
    }
}
