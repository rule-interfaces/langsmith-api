import Coder_Macros
public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFeedbackCountMetric: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.CustomChartFeedbackCountMetric.TypeValue.count)
        public let type: LangSmith.CustomChartFeedbackCountMetric.TypeValue
        public let entity: LangSmith.CustomChartFeedbackCountMetric.Entity
        public var params: LangSmith.CustomChartFeedbackCountMetricParams
        public var filter: String?

        public init(params: LangSmith.CustomChartFeedbackCountMetricParams, filter: String? = nil) {
            self.params = params
            self.filter = filter
            self.type = .count
            self.entity = .feedback
        }

        private init(
            type: LangSmith.CustomChartFeedbackCountMetric.TypeValue,
            entity: LangSmith.CustomChartFeedbackCountMetric.Entity,
            params: LangSmith.CustomChartFeedbackCountMetricParams,
            filter: String?
        ) {
            self.type = type
            self.entity = entity
            self.params = params
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartFeedbackCountMetric.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFeedbackCountMetric.Entity {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFeedbackCountMetric {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case count
    }
}

extension LangSmith.CustomChartFeedbackCountMetric {
    public enum Entity: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feedback
    }
}
