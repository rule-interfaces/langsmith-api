public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsMcpGateway: Hashable, Sendable, JSON.Coded {
        public var authType: String?
        public var binding: LangSmith.McpVendorsMcpGatewayBinding?
        public var createdAt: String?
        public var description: String?
        public var id: String?
        public var instructions: String?
        public var name: String?
        public var slug: String?
        public var status: String?
        public var toolFilter: LangSmith.McpVendorsMcpGatewayToolFilter?
        public var updatedAt: String?

        public init(
            authType: String? = nil,
            binding: LangSmith.McpVendorsMcpGatewayBinding? = nil,
            createdAt: String? = nil,
            description: String? = nil,
            id: String? = nil,
            instructions: String? = nil,
            name: String? = nil,
            slug: String? = nil,
            status: String? = nil,
            toolFilter: LangSmith.McpVendorsMcpGatewayToolFilter? = nil,
            updatedAt: String? = nil
        ) {
            self.authType = authType
            self.binding = binding
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.instructions = instructions
            self.name = name
            self.slug = slug
            self.status = status
            self.toolFilter = toolFilter
            self.updatedAt = updatedAt
        }
    }
}
