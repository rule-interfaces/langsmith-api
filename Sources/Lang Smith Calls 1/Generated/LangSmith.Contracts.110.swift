public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Workspaces: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var workspaces: LangSmith.Path.V1.Workspaces { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(includeDeleted: Bool? = nil, dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> [LangSmith.TenantForUser] {
        try await self.contract.v1.workspaces.list(LangSmithContracts1.V1.Workspaces.Request.ListQuery(includeDeleted: includeDeleted, dataPlaneId: dataPlaneId))
    }

    public func create(displayName: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, tenantHandle: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TenantForUser {
        try await self.contract.v1.workspaces.create(LangSmithContracts1.V1.Workspaces.Request.Create(displayName: displayName, id: id, tenantHandle: tenantHandle))
    }
}
