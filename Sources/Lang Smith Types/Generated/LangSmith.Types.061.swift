public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsListMcpGatewaysResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.McpVendorsMcpGateway]?
        public var limit: Int64?
        public var offset: Int64?
        public var pageCount: Int64?
        public var totalCount: Int64?

        public init(items: [LangSmith.McpVendorsMcpGateway]? = nil, limit: Int64? = nil, offset: Int64? = nil, pageCount: Int64? = nil, totalCount: Int64? = nil) {
            self.items = items
            self.limit = limit
            self.offset = offset
            self.pageCount = pageCount
            self.totalCount = totalCount
        }
    }
}
