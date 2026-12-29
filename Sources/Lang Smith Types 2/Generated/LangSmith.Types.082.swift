public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsListVendorToolsResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var tools: [LangSmith.McpVendorsVendorTool]?
        public var total: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil, tools: [LangSmith.McpVendorsVendorTool]? = nil, total: Int64? = nil) {
            self.limit = limit
            self.offset = offset
            self.tools = tools
            self.total = total
        }
    }
}
