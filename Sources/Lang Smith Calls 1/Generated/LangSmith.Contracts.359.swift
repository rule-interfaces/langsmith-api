public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct Role: Sendable {
        package let contract: LangSmithContracts.API
        package let roleId: String
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public func role(_ roleId: String) -> LangSmith.Path.V1.Platform.Orgs.Current.Role { .init(contract: contract, roleId: roleId) }
}
