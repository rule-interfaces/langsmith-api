public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsArcadeSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var isConfigured: Bool?
        public var organizationId: String?
        public var projectId: String?

        public init(isConfigured: Bool? = nil, organizationId: String? = nil, projectId: String? = nil) {
            self.isConfigured = isConfigured
            self.organizationId = organizationId
            self.projectId = projectId
        }
    }
}
