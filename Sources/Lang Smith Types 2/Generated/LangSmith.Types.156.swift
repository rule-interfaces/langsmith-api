public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFeedbackScoreMetricScalar: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.CustomChartFeedbackScoreMetricScalar.TypeValue
        public let field: LangSmith.CustomChartFeedbackScoreMetricScalar.Field
        public var params: LangSmith.CustomChartFeedbackScoreMetricScalarParams
        public var filter: String?

        public init(type: LangSmith.CustomChartFeedbackScoreMetricScalar.TypeValue, params: LangSmith.CustomChartFeedbackScoreMetricScalarParams, filter: String? = nil) {
            self.type = type
            self.params = params
            self.filter = filter
            self.field = .feedbackScore
        }

        private init(
            type: LangSmith.CustomChartFeedbackScoreMetricScalar.TypeValue,
            field: LangSmith.CustomChartFeedbackScoreMetricScalar.Field,
            params: LangSmith.CustomChartFeedbackScoreMetricScalarParams,
            filter: String?
        ) {
            self.type = type
            self.field = field
            self.params = params
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartFeedbackScoreMetricScalar.TypeValue {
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

extension LangSmith.CustomChartFeedbackScoreMetricScalar.Field {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFeedbackScoreMetricScalar {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case sum(String)
        indirect case max(String)
        indirect case min(String)
        indirect case avg(String)
        case other(JSON)
    }
}

extension LangSmith.CustomChartFeedbackScoreMetricScalar {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feedbackScore = "feedback_score"
    }
}
