public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Tenants: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var tenants: LangSmith.Path.V1.Tenants { .init(contract: contract) }
}

extension LangSmith.Path.V1.Tenants {
    public func list(skipCreate: Bool? = nil, includeDeleted: Bool? = nil) async throws(LangSmith.Failure) -> [LangSmith.TenantForUser] {
        try await self.contract.v1.tenants.list(LangSmithContracts3.V1.Tenants.Request.ListQuery(skipCreate: skipCreate, includeDeleted: includeDeleted))
    }

    public func create(
        displayName: String,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        tenantHandle: String? = nil,
        isPersonal: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Tenant {
        try await self.contract.v1.tenants.create(
            LangSmithContracts3.V1.Tenants.Request.Create(displayName: displayName, id: id, organizationId: organizationId, tenantHandle: tenantHandle, isPersonal: isPersonal)
        )
    }
}
