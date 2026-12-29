public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsCreateEvaluatorResponse: Hashable, Sendable, JSON.Coded {
        public var evaluator: LangSmith.EvaluatorsEvaluator?

        public init(evaluator: LangSmith.EvaluatorsEvaluator? = nil) {
            self.evaluator = evaluator
        }
    }
}
