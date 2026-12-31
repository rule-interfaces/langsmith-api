public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsBulkDeleteEvaluatorFailedItem: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var id: String?

        public init(error: String? = nil, id: String? = nil) {
            self.error = error
            self.id = id
        }
    }
}
