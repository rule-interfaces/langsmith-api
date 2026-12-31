public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsArcadeAccountProject: Hashable, Sendable, JSON.Coded {
        public var isDefault: Bool?
        public var name: String?
        public var organizationId: String?
        public var projectId: String?

        public init(isDefault: Bool? = nil, name: String? = nil, organizationId: String? = nil, projectId: String? = nil) {
            self.isDefault = isDefault
            self.name = name
            self.organizationId = organizationId
            self.projectId = projectId
        }
    }
}
