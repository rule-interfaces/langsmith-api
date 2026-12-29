public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet.Org {
    public struct Tenants: Sendable {
        package let contract: LangSmithContracts.API
        package let orgId: String
    }
}

extension LangSmith.Path.V1.Fleet.Org {
    public var tenants: LangSmith.Path.V1.Fleet.Org.Tenants { .init(contract: contract, orgId: orgId) }
}

extension LangSmith.Path.V1.Fleet.Org.Tenants {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TenantsListTenantsResponse {
        try await self.contract.v1.fleet.orgs.tenants.list(orgId: self.orgId, LangSmithContracts4.V1.Fleet.Orgs.Tenants.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }
}
