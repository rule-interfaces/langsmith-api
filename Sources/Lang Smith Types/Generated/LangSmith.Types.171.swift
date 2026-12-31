public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTrace: Hashable, Sendable, JSON.Coded {
        public var queryMetadata: JSON?
        public var rootRun: LangSmith.QueryRunResponse?
        public var traceAggregates: LangSmith.QueryTraceAggregates?

        @inline(never)
        public init(queryMetadata: JSON? = nil, rootRun: LangSmith.QueryRunResponse? = nil, traceAggregates: LangSmith.QueryTraceAggregates? = nil) {
            self.queryMetadata = queryMetadata
            self.rootRun = rootRun
            self.traceAggregates = traceAggregates
        }
    }
}
