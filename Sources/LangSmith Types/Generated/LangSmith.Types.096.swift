public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryQueryTraceResponseBody: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.QueryRunResponse]?
        public var nextCursor: String?

        public init(items: [LangSmith.QueryRunResponse]? = nil, nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
