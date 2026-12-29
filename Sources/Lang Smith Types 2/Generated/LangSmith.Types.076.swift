public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsBulkDeleteEvaluatorsResponse: Hashable, Sendable, JSON.Coded {
        public var failed: [LangSmith.EvaluatorsBulkDeleteEvaluatorFailedItem]?
        public var succeeded: [String]?

        public init(failed: [LangSmith.EvaluatorsBulkDeleteEvaluatorFailedItem]? = nil, succeeded: [String]? = nil) {
            self.failed = failed
            self.succeeded = succeeded
        }
    }
}
