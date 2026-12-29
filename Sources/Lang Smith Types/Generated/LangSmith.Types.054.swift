public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsListEvaluatorsResponse: Hashable, Sendable, JSON.Coded {
        public var evaluators: [LangSmith.EvaluatorsEvaluator]?
        public var total: Int64?

        public init(evaluators: [LangSmith.EvaluatorsEvaluator]? = nil, total: Int64? = nil) {
            self.evaluators = evaluators
            self.total = total
        }
    }
}
