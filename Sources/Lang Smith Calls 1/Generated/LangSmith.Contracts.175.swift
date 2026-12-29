public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Identity {
    public struct Pending: Sendable {
        package let contract: LangSmithContracts.API
        package let identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current.Identity {
    public var pending: LangSmith.Path.V1.Orgs.Current.Identity.Pending { .init(contract: contract, identityId: identityId) }
}

extension LangSmith.Path.V1.Orgs.Current.Identity.Pending {
    public func update(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, roleName: String? = nil) async throws(LangSmith.Failure) -> LangSmith.OrgPendingIdentity {
        try await self.contract.v1.orgs.current.members.pending.update(
            identityId: self.identityId,
            LangSmithContracts1.V1.Orgs.Current.Members.Pending.Request.Update(roleId: roleId, roleName: roleName)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgs.current.members.pending.delete(identityId: self.identityId) }
}
