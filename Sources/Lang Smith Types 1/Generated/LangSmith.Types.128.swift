import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartMetricCount: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.CustomChartMetricCount.TypeValue.count)
        public let type: LangSmith.CustomChartMetricCount.TypeValue
        public var filter: String?

        public init(filter: String? = nil) {
            self.filter = filter
            self.type = .count
        }

        private init(type: LangSmith.CustomChartMetricCount.TypeValue, filter: String?) {
            self.type = type
            self.filter = filter
        }
    }
}

extension LangSmith.CustomChartMetricCount.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartMetricCount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case count
    }
}
