public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current {
    public struct Roles: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var roles: LangSmith.Path.V1.Orgs.Current.Roles { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Roles {
    public func list(
        sortBy: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortBy]? = nil,
        sortOrder: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortOrder]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Role] {
        try await self.contract.v1.orgs.current.roles.list(LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery(sortBy: sortBy, sortOrder: sortOrder))
    }

    public func create(
        displayName: String,
        description: String,
        permissions: [String],
        accessScope: LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create.AccessScope? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Role {
        try await self.contract.v1.orgs.current.roles.create(
            LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create(displayName: displayName, description: description, permissions: permissions, accessScope: accessScope)
        )
    }
}
