public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagTransitionsTagTransitionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var transitions: [LangSmith.TagTransitionsTagTransition]?

        public init(total: Int64? = nil, transitions: [LangSmith.TagTransitionsTagTransition]? = nil) {
            self.total = total
            self.transitions = transitions
        }
    }
}
