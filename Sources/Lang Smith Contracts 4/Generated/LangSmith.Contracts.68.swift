public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.AgentBuilder {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.IntegrationsAgentBuilderIntegrationsPayload
            func replace(_ request: LangSmithContracts4.V1.AgentBuilder.Integrations.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.IntegrationsAgentBuilderIntegrationsPayload
        }
    }
}

extension LangSmithContracts4.V1.AgentBuilder.Integrations: HTTP.Interface {}

extension LangSmithContracts4.V1.AgentBuilder.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agent-builder/integrations"
    }
}

extension LangSmithContracts4.V1.AgentBuilder.Integrations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/agent-builder/integrations"
        HTTP.Body.json(LangSmithContracts4.V1.AgentBuilder.Integrations.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.AgentBuilder.Integrations {
    public enum Request {}
}

extension LangSmithContracts4.V1.AgentBuilder.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var integrationOverrides: [LangSmith.IntegrationsIntegrationOverrideUpdate]?
        public var integrationsEnabledByDefault: Bool?

        public init(integrationOverrides: [LangSmith.IntegrationsIntegrationOverrideUpdate]? = nil, integrationsEnabledByDefault: Bool? = nil) {
            self.integrationOverrides = integrationOverrides
            self.integrationsEnabledByDefault = integrationsEnabledByDefault
        }
    }
}
