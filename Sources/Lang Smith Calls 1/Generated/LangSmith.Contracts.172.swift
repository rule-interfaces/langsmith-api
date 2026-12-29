public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current {
    public struct Role: Sendable {
        package let contract: LangSmithContracts.API
        package let roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public func role(_ roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Current.Role { .init(contract: contract, roleId: roleId) }
}

extension LangSmith.Path.V1.Orgs.Current.Role {
    public func update(displayName: String, description: String, permissions: [String]) async throws(LangSmith.Failure) -> LangSmith.Role {
        try await self.contract.v1.orgs.current.roles.update(
            roleId: self.roleId,
            LangSmithContracts1.V1.Orgs.Current.Roles.Request.Update(displayName: displayName, description: description, permissions: permissions)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.Role { try await self.contract.v1.orgs.current.roles.delete(roleId: self.roleId) }
}
