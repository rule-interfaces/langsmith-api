public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsMcpGatewayToolFilter: Hashable, Sendable, JSON.Coded {
        public var allowedTools: [String]?

        public init(allowedTools: [String]? = nil) {
            self.allowedTools = allowedTools
        }
    }
}
