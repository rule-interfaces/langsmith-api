public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2 {
    public struct PlaygroundSettings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var playgroundSettings: LangSmith.Path.V2.PlaygroundSettings { .init(contract: contract) }
}

extension LangSmith.Path.V2.PlaygroundSettings {
    public func list(
        scope: LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery.Scope? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListPlaygroundSettingsResponse {
        try await self.contract.v2.playgroundSettings.list(LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery(scope: scope, pageSize: pageSize, cursor: cursor))
    }
}
