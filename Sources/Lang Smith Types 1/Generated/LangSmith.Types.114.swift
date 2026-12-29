public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesUpdateDataPlaneTTLSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var longDays: Int64?
        public var shortDays: Int64?

        public init(enabled: Bool? = nil, longDays: Int64? = nil, shortDays: Int64? = nil) {
            self.enabled = enabled
            self.longDays = longDays
            self.shortDays = shortDays
        }
    }
}
