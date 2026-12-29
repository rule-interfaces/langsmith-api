public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct PlaygroundSettingsStep: Sendable {
        package let contract: LangSmithContracts.API
        package let playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func playgroundSettings(_ playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.PlaygroundSettingsStep {
        .init(contract: contract, playgroundSettingsId: playgroundSettingsId)
    }
}

extension LangSmith.Path.V1.PlaygroundSettingsStep {
    public func get() async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse { try await self.contract.v1.playgroundSettings.get(playgroundSettingsId: self.playgroundSettingsId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        settings: JSON? = nil,
        options: LangSmith.PlaygroundSavedOptions? = nil,
        availableInPlayground: Bool? = nil,
        availableInEvaluators: Bool? = nil,
        availableInAgentBuilder: Bool? = nil,
        availableInPolly: Bool? = nil,
        availableInInsightsHeavy: Bool? = nil,
        availableInInsightsLight: Bool? = nil,
        oauthEnabled: Bool? = nil,
        oauthTokenUrl: String? = nil,
        oauthClientId: String? = nil,
        oauthClientSecret: String? = nil,
        oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Update.OauthTokenEndpointAuthMethod? = nil,
        oauthParams: [String: [String]]? = nil,
        oauthHeaders: [String: [String]]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse {
        try await self.contract.v1.playgroundSettings.update(
            playgroundSettingsId: self.playgroundSettingsId,
            LangSmithContracts3.V1.PlaygroundSettings.Request.Update(
                name: name,
                description: description,
                settings: settings,
                options: options,
                availableInPlayground: availableInPlayground,
                availableInEvaluators: availableInEvaluators,
                availableInAgentBuilder: availableInAgentBuilder,
                availableInPolly: availableInPolly,
                availableInInsightsHeavy: availableInInsightsHeavy,
                availableInInsightsLight: availableInInsightsLight,
                oauthEnabled: oauthEnabled,
                oauthTokenUrl: oauthTokenUrl,
                oauthClientId: oauthClientId,
                oauthClientSecret: oauthClientSecret,
                oauthTokenEndpointAuthMethod: oauthTokenEndpointAuthMethod,
                oauthParams: oauthParams,
                oauthHeaders: oauthHeaders
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.playgroundSettings.delete(playgroundSettingsId: self.playgroundSettingsId) }
}
