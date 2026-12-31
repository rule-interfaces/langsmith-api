public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationsIntegrationCatalogEntry: Hashable, Sendable, JSON.Coded {
        public var canInvoke: Bool?
        public var displayName: String?
        public var id: String?
        public var key: String?

        public init(canInvoke: Bool? = nil, displayName: String? = nil, id: String? = nil, key: String? = nil) {
            self.canInvoke = canInvoke
            self.displayName = displayName
            self.id = id
            self.key = key
        }
    }
}
