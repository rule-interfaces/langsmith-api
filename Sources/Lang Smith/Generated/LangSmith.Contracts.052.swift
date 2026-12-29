public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.AgentBuilder {
    public struct Integrations: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.AgentBuilder {
    public var integrations: LangSmith.Path.V1.AgentBuilder.Integrations { .init(contract: contract) }
}

extension LangSmith.Path.V1.AgentBuilder.Integrations {
    public func get() async throws(LangSmith.Failure) -> LangSmith.IntegrationsAgentBuilderIntegrationsPayload { try await self.contract.v1.agentBuilder.integrations.get() }

    public func replace(
        integrationOverrides: [LangSmith.IntegrationsIntegrationOverrideUpdate]? = nil,
        integrationsEnabledByDefault: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.IntegrationsAgentBuilderIntegrationsPayload {
        try await self.contract.v1.agentBuilder.integrations.replace(
            LangSmithContracts4.V1.AgentBuilder.Integrations.Request.Replace(integrationOverrides: integrationOverrides, integrationsEnabledByDefault: integrationsEnabledByDefault)
        )
    }
}
