import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.Role {
    public struct AccessPolicies: Sendable {
        package let contract: LangSmithContracts.API
        package let roleId: String
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Role {
    public var accessPolicies: LangSmith.Path.V1.Platform.Orgs.Current.Role.AccessPolicies { .init(contract: contract, roleId: roleId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Role.AccessPolicies {
    public func create(accessPolicyIds: [String]? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.orgs.current.roles.accessPolicies.create(
            roleId: self.roleId,
            LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.Create(accessPolicyIds: accessPolicyIds)
        )
    }

    public func delete(accessPolicyIds: [String]) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.orgs.current.roles.accessPolicies.delete(
            roleId: self.roleId,
            LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.DeleteQuery(accessPolicyIds: accessPolicyIds)
        )
    }
}
