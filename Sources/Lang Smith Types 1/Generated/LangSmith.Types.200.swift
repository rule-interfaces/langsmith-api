public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsSpendDay: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var spendUsd: Double?
        public var traceCount: Int64?

        public init(date: String? = nil, spendUsd: Double? = nil, traceCount: Int64? = nil) {
            self.date = date
            self.spendUsd = spendUsd
            self.traceCount = traceCount
        }
    }
}
