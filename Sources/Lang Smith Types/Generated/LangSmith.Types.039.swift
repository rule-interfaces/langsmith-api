public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleCustomChartResponseBase: Hashable, Sendable, JSON.Coded {
        public var data: [LangSmith.CustomChartsDataPoint]

        public init(data: [LangSmith.CustomChartsDataPoint]) {
            self.data = data
        }
    }
}
