public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct Members: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var members: LangSmith.Path.V1.Orgs.Current.Members { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationMembers { try await self.contract.v1.orgs.current.members.get() }

    public func create(
        email: String,
        readOnly: Bool? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        roleName: String? = nil,
        workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        workspaceRoleName: String? = nil,
        password: String? = nil,
        fullName: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PendingIdentity {
        try await self.contract.v1.orgs.current.members.create(
            LangSmithContracts1.V1.Orgs.Current.Members.Request.Create(
                email: email,
                readOnly: readOnly,
                roleId: roleId,
                roleName: roleName,
                workspaceIds: workspaceIds,
                workspaceRoleId: workspaceRoleId,
                workspaceRoleName: workspaceRoleName,
                password: password,
                fullName: fullName
            )
        )
    }
}
