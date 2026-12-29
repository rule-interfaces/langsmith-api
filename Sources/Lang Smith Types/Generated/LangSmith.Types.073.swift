public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsListAgentsResponse: Hashable, Sendable, JSON.Coded {
        public var grantsEnforced: Bool?
        public var items: [LangSmith.AgentsAgentSummary]?
        public var nextCursor: String?

        public init(grantsEnforced: Bool? = nil, items: [LangSmith.AgentsAgentSummary]? = nil, nextCursor: String? = nil) {
            self.grantsEnforced = grantsEnforced
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
