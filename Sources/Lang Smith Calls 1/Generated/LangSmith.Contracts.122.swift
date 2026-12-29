public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Members: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var members: LangSmith.Path.V1.Workspaces.Current.Members { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TenantMembers { try await self.contract.v1.workspaces.current.members.get() }

    public func create(
        userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        readOnly: Bool? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Identity {
        try await self.contract.v1.workspaces.current.members.create(
            LangSmithContracts1.V1.Workspaces.Current.Members.Request.Create(userId: userId, orgIdentityId: orgIdentityId, lsUserId: lsUserId, readOnly: readOnly, roleId: roleId)
        )
    }
}
