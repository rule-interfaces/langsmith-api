public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutRow: Hashable, Sendable, JSON.Coded {
        public var heightUnits: Int64
        public var items: [LangSmith.DashboardLayoutItem]

        public init(heightUnits: Int64, items: [LangSmith.DashboardLayoutItem]) {
            self.heightUnits = heightUnits
            self.items = items
        }
    }
}
