public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct Dashboard: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var dashboard: LangSmith.Path.V1.Orgs.Current.Dashboard { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Dashboard {
    public func get(
        type: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.TypeValue,
        colorScheme: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.ColorScheme? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OrganizationDashboard {
        try await self.contract.v1.orgs.current.dashboard.get(LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery(type: type, colorScheme: colorScheme))
    }
}
