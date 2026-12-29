public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartMetricPercentileParams: Hashable, Sendable, JSON.Coded {
        public var p: Double

        public init(p: Double) {
            self.p = p
        }
    }
}
