public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationsIntegrationOverrideUpdate: Hashable, Sendable, JSON.Coded {
        public var integrationKey: String?
        public var isEnabled: Bool?

        public init(integrationKey: String? = nil, isEnabled: Bool? = nil) {
            self.integrationKey = integrationKey
            self.isEnabled = isEnabled
        }
    }
}
