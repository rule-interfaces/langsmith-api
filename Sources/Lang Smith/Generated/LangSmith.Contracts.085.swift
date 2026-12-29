public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Workspace: Sendable {
        package let contract: LangSmithContracts.API
        package let workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func workspace(_ workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspace { .init(contract: contract, workspaceId: workspaceId) }
}

extension LangSmith.Path.V1.Workspace {
    public func get(includeDeleted: Bool? = nil, dataPlaneId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> LangSmith.TenantForUser {
        try await self.contract.v1.workspaces.get(workspaceId: self.workspaceId, LangSmithContracts1.V1.Workspaces.Request.GetQuery(includeDeleted: includeDeleted, dataPlaneId: dataPlaneId))
    }

    public func update(displayName: String) async throws(LangSmith.Failure) -> LangSmith.TenantForUser {
        try await self.contract.v1.workspaces.update(workspaceId: self.workspaceId, LangSmithContracts1.V1.Workspaces.Request.Update(displayName: displayName))
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.workspaces.delete(workspaceId: self.workspaceId) }
}
