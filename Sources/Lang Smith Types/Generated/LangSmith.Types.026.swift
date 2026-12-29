public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleLogsPaginatedResponse: Hashable, Sendable, JSON.Coded {
        public var logs: [LangSmith.RuleLog]
        public var cursor: String?

        public init(logs: [LangSmith.RuleLog], cursor: String? = nil) {
            self.logs = logs
            self.cursor = cursor
        }
    }
}
