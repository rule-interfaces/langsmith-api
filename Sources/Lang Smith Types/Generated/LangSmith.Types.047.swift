public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentplatformAgentListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AgentplatformAgent]
        public var nextCursor: String?
        public var totalCount: Int64?

        public init(items: [LangSmith.AgentplatformAgent], nextCursor: String? = nil, totalCount: Int64? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.totalCount = totalCount
        }
    }
}
