public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryAISearchClarification: Hashable, Sendable, JSON.Coded {
        public var options: [LangSmith.QueryAISearchClarificationOption]?

        public init(options: [LangSmith.QueryAISearchClarificationOption]? = nil) {
            self.options = options
        }
    }
}
