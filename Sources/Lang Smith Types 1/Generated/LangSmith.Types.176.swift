public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRunCompletionCostDetails: Hashable, Sendable, JSON.Coded {
        public var raw: [String: Double]?

        public init(raw: [String: Double]? = nil) {
            self.raw = raw
        }
    }
}
