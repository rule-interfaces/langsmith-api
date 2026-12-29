public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRunCompletionTokenDetails: Hashable, Sendable, JSON.Coded {
        public var raw: [String: Int64]?

        public init(raw: [String: Int64]? = nil) {
            self.raw = raw
        }
    }
}
