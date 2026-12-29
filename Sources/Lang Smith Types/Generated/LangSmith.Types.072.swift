public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsListToolsResponse: Hashable, Sendable, JSON.Coded {
        public var nextOffset: Int64?
        public var tools: [LangSmith.ToolsTool]?
        public var total: Int64?

        public init(nextOffset: Int64? = nil, tools: [LangSmith.ToolsTool]? = nil, total: Int64? = nil) {
            self.nextOffset = nextOffset
            self.tools = tools
            self.total = total
        }
    }
}
