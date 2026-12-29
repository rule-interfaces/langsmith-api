public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationsAgentBuilderIntegrationsPayload: Hashable, Sendable, JSON.Coded {
        public var integrationCatalog: [LangSmith.IntegrationsIntegrationCatalogEntry]?
        public var integrationOverrides: [LangSmith.IntegrationsIntegrationOverride]?
        public var integrationsEnabledByDefault: Bool?

        public init(
            integrationCatalog: [LangSmith.IntegrationsIntegrationCatalogEntry]? = nil,
            integrationOverrides: [LangSmith.IntegrationsIntegrationOverride]? = nil,
            integrationsEnabledByDefault: Bool? = nil
        ) {
            self.integrationCatalog = integrationCatalog
            self.integrationOverrides = integrationOverrides
            self.integrationsEnabledByDefault = integrationsEnabledByDefault
        }
    }
}
