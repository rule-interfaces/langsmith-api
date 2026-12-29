public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxUsageCostsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.SandboxesSandboxUsageCost]
        public var daily: LangSmith.SandboxesSandboxUsageDailyResponse?
        public var nextCursor: String?
        public var totals: LangSmith.SandboxesSandboxUsageCostTotals?

        public init(
            items: [LangSmith.SandboxesSandboxUsageCost],
            daily: LangSmith.SandboxesSandboxUsageDailyResponse? = nil,
            nextCursor: String? = nil,
            totals: LangSmith.SandboxesSandboxUsageCostTotals? = nil
        ) {
            self.items = items
            self.daily = daily
            self.nextCursor = nextCursor
            self.totals = totals
        }
    }
}
