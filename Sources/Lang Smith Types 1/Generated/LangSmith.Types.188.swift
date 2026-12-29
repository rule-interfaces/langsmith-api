public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneTTLSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var longDays: Int64
        public var shortDays: Int64

        public init(enabled: Bool, longDays: Int64, shortDays: Int64) {
            self.enabled = enabled
            self.longDays = longDays
            self.shortDays = shortDays
        }
    }
}
