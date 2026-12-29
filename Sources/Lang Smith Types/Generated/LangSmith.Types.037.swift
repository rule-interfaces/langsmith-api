public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartCreatePreview: Hashable, Sendable, JSON.Coded {
        public var series: [LangSmith.CustomChartSeriesInput]
        public var commonFilters: LangSmith.CustomChartSeriesFilters?

        public init(series: [LangSmith.CustomChartSeriesInput], commonFilters: LangSmith.CustomChartSeriesFilters? = nil) {
            self.series = series
            self.commonFilters = commonFilters
        }
    }
}
