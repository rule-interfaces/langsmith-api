public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartMetricRatioOutput: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.CustomChartMetricRatioOutput.TypeValue
        public var numerator: LangSmith.CustomChartMetricRatioOutput.Numerator
        public var denominator: LangSmith.CustomChartMetricRatioOutput.Denominator

        public init(numerator: LangSmith.CustomChartMetricRatioOutput.Numerator, denominator: LangSmith.CustomChartMetricRatioOutput.Denominator) {
            self.numerator = numerator
            self.denominator = denominator
            self.type = .ratio
        }

        private init(
            type: LangSmith.CustomChartMetricRatioOutput.TypeValue,
            numerator: LangSmith.CustomChartMetricRatioOutput.Numerator,
            denominator: LangSmith.CustomChartMetricRatioOutput.Denominator
        ) {
            self.type = type
            self.numerator = numerator
            self.denominator = denominator
        }
    }
}

extension LangSmith.CustomChartMetricRatioOutput.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartMetricRatioOutput.Numerator {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("percentile") && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricPercentile(try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("count") && json["entity"] == .string("feedback") {
                    return .customChartFeedbackCountMetric(try LangSmith.CustomChartFeedbackCountMetric.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricScalar(try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("percentile") { return .customChartMetricPercentile(try LangSmith.CustomChartMetricPercentile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("count") { return .customChartMetricCount(try LangSmith.CustomChartMetricCount.coder.parse(json: json)) }
                if json.isObject && LangSmith.has(json, ["type", "field"]) { return .customChartMetricScalar(try LangSmith.CustomChartMetricScalar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartFeedbackCountMetric(let value): try LangSmith.CustomChartFeedbackCountMetric.coder.json(value)
                case .customChartMetricCount(let value): try LangSmith.CustomChartMetricCount.coder.json(value)
                case .customChartFeedbackScoreMetricScalar(let value): try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.json(value)
                case .customChartMetricScalar(let value): try LangSmith.CustomChartMetricScalar.coder.json(value)
                case .customChartFeedbackScoreMetricPercentile(let value): try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.json(value)
                case .customChartMetricPercentile(let value): try LangSmith.CustomChartMetricPercentile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartMetricRatioOutput.Denominator {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("percentile") && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricPercentile(try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("count") && json["entity"] == .string("feedback") {
                    return .customChartFeedbackCountMetric(try LangSmith.CustomChartFeedbackCountMetric.coder.parse(json: json))
                }
                if json.isObject && json["field"] == .string("feedback_score") {
                    return .customChartFeedbackScoreMetricScalar(try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("percentile") { return .customChartMetricPercentile(try LangSmith.CustomChartMetricPercentile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("count") { return .customChartMetricCount(try LangSmith.CustomChartMetricCount.coder.parse(json: json)) }
                if json.isObject && LangSmith.has(json, ["type", "field"]) { return .customChartMetricScalar(try LangSmith.CustomChartMetricScalar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartFeedbackCountMetric(let value): try LangSmith.CustomChartFeedbackCountMetric.coder.json(value)
                case .customChartMetricCount(let value): try LangSmith.CustomChartMetricCount.coder.json(value)
                case .customChartFeedbackScoreMetricScalar(let value): try LangSmith.CustomChartFeedbackScoreMetricScalar.coder.json(value)
                case .customChartMetricScalar(let value): try LangSmith.CustomChartMetricScalar.coder.json(value)
                case .customChartFeedbackScoreMetricPercentile(let value): try LangSmith.CustomChartFeedbackScoreMetricPercentile.coder.json(value)
                case .customChartMetricPercentile(let value): try LangSmith.CustomChartMetricPercentile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartMetricRatioOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ratio
    }
}

extension LangSmith.CustomChartMetricRatioOutput {
    public enum Numerator: Hashable, Sendable, JSON.Coded {
        indirect case customChartFeedbackCountMetric(LangSmith.CustomChartFeedbackCountMetric)
        indirect case customChartMetricCount(LangSmith.CustomChartMetricCount)
        indirect case customChartFeedbackScoreMetricScalar(LangSmith.CustomChartFeedbackScoreMetricScalar)
        indirect case customChartMetricScalar(LangSmith.CustomChartMetricScalar)
        indirect case customChartFeedbackScoreMetricPercentile(LangSmith.CustomChartFeedbackScoreMetricPercentile)
        indirect case customChartMetricPercentile(LangSmith.CustomChartMetricPercentile)
        case other(JSON)
    }
}

extension LangSmith.CustomChartMetricRatioOutput {
    public enum Denominator: Hashable, Sendable, JSON.Coded {
        indirect case customChartFeedbackCountMetric(LangSmith.CustomChartFeedbackCountMetric)
        indirect case customChartMetricCount(LangSmith.CustomChartMetricCount)
        indirect case customChartFeedbackScoreMetricScalar(LangSmith.CustomChartFeedbackScoreMetricScalar)
        indirect case customChartMetricScalar(LangSmith.CustomChartMetricScalar)
        indirect case customChartFeedbackScoreMetricPercentile(LangSmith.CustomChartFeedbackScoreMetricPercentile)
        indirect case customChartMetricPercentile(LangSmith.CustomChartMetricPercentile)
        case other(JSON)
    }
}
