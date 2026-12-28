public import LangSmith_Calls_1
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.Workspaces.Current {
    public struct TtlSettings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Workspaces.Current {
    public var ttlSettings: LangSmith.Path.Workspaces.Current.TtlSettings { .init(contract: contract) }
}

extension LangSmith.Path.Workspaces.Current.TtlSettings {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TtlSettingsTTLSettingsResponse { try await self.contract.workspaces.current.ttlSettings.get() }

    public func replace(longlivedTtlDays: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.TtlSettingsTTLSettingsResponse {
        try await self.contract.workspaces.current.ttlSettings.replace(LangSmithContracts.API.Workspaces.Current.TtlSettings.Request.Replace(longlivedTtlDays: longlivedTtlDays))
    }
}
