public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsToolSpec: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var mcpServerName: String?
        public var mcpServerUrl: String?
        public var name: String?

        public init(displayName: String? = nil, mcpServerName: String? = nil, mcpServerUrl: String? = nil, name: String? = nil) {
            self.displayName = displayName
            self.mcpServerName = mcpServerName
            self.mcpServerUrl = mcpServerUrl
            self.name = name
        }
    }
}
