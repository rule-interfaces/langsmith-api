public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GranularUsageStride: Hashable, Sendable, JSON.Coded {
        public var days: Int64?
        public var hours: Int64?

        public init(days: Int64? = nil, hours: Int64? = nil) {
            self.days = days
            self.hours = hours
        }
    }
}
