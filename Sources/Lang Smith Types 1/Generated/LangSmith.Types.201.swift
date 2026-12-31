public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsSpendLimit: Hashable, Sendable, JSON.Coded {
        public var limitUsd: Double?
        public var utilizationPct: Double?
        public var window: String?

        public init(limitUsd: Double? = nil, utilizationPct: Double? = nil, window: String? = nil) {
            self.limitUsd = limitUsd
            self.utilizationPct = utilizationPct
            self.window = window
        }
    }
}
