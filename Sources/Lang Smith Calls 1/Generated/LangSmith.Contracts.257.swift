public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct PlaygroundSettings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var playgroundSettings: LangSmith.Path.V1.PlaygroundSettings { .init(contract: contract) }
}

extension LangSmith.Path.V1.PlaygroundSettings {
    public func list(scope: LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery.Scope? = nil) async throws(LangSmith.Failure) -> [LangSmith.PlaygroundSettingsResponse] {
        try await self.contract.v1.playgroundSettings.list(LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery(scope: scope))
    }

    public func create(
        settings: JSON,
        name: String? = nil,
        description: String? = nil,
        options: LangSmith.PlaygroundSavedOptions? = nil,
        settingsType: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.SettingsType? = nil,
        scope: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.Scope? = nil,
        oauthEnabled: Bool? = nil,
        oauthTokenUrl: String? = nil,
        oauthClientId: String? = nil,
        oauthClientSecret: String? = nil,
        oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.OauthTokenEndpointAuthMethod? = nil,
        oauthParams: [String: [String]]? = nil,
        oauthHeaders: [String: [String]]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse {
        try await self.contract.v1.playgroundSettings.create(
            LangSmithContracts3.V1.PlaygroundSettings.Request.Create(
                settings: settings,
                name: name,
                description: description,
                options: options,
                settingsType: settingsType,
                scope: scope,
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
}
