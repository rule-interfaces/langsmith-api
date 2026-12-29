import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies {
    public struct Role: Sendable {
        package let contract: LangSmithContracts.API
        package let roleId: String
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies {
    public func role(_ roleId: String) -> LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies.Role { .init(contract: contract, roleId: roleId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies.Role {
    public func accessPolicies(accessPolicyIds: [String]? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.orgs.current.accessPolicies.roles.accessPolicies(
            roleId: self.roleId,
            LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.Request.AccessPolicies(accessPolicyIds: accessPolicyIds)
        )
    }
}
