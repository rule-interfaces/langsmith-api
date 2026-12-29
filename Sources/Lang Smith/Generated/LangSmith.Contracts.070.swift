public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet.Tenant {
    public struct User: Sendable {
        package let contract: LangSmithContracts.API
        package let tenantId: String
        package let id: String
    }
}

extension LangSmith.Path.V1.Fleet.Tenant {
    public func user(_ id: String) -> LangSmith.Path.V1.Fleet.Tenant.User { .init(contract: contract, tenantId: tenantId, id: id) }
}

extension LangSmith.Path.V1.Fleet.Tenant.User {
    public func get() async throws(LangSmith.Failure) -> LangSmith.UsersUserRef { try await self.contract.v1.fleet.tenants.users.get(tenantId: self.tenantId, id: self.id) }
}
