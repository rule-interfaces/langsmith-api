public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsListMcpVendorsResponse: Hashable, Sendable, JSON.Coded {
        public var mcpVendors: [LangSmith.McpVendorsMcpVendor]?

        public init(mcpVendors: [LangSmith.McpVendorsMcpVendor]? = nil) {
            self.mcpVendors = mcpVendors
        }
    }
}
