public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsPublicSharedThreadTraceRunsResponseBody: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.QueryRunResponse]

        public init(items: [LangSmith.QueryRunResponse]) {
            self.items = items
        }
    }
}
