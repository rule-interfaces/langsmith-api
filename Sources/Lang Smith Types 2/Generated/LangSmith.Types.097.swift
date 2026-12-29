public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsTool: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var description: String?
        public var enabled: Bool?
        public var handle: String?
        public var id: String?
        public var metadata: JSON?
        public var name: String?
        public var parameters: JSON?
        public var returns: JSON?
        public var tenantId: String?
        public var updatedAt: String?

        public init(
            createdAt: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            handle: String? = nil,
            id: String? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            parameters: JSON? = nil,
            returns: JSON? = nil,
            tenantId: String? = nil,
            updatedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.enabled = enabled
            self.handle = handle
            self.id = id
            self.metadata = metadata
            self.name = name
            self.parameters = parameters
            self.returns = returns
            self.tenantId = tenantId
            self.updatedAt = updatedAt
        }
    }
}
