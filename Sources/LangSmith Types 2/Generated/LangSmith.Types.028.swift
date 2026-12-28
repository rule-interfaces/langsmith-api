public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorTopLevel: Hashable, Sendable, JSON.Coded {
        public var structured: LangSmith.EvaluatorStructuredOutput

        public init(structured: LangSmith.EvaluatorStructuredOutput) {
            self.structured = structured
        }
    }
}
