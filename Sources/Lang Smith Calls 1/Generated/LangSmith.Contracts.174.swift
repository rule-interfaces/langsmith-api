public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct Identity: Sendable {
        package let contract: LangSmithContracts.API
        package let identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public func identity(_ identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Current.Identity { .init(contract: contract, identityId: identityId) }
}

extension LangSmith.Path.V1.Orgs.Current.Identity {
    public func update(password: String? = nil, fullName: String? = nil, roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.members.update(
            identityId: self.identityId,
            LangSmithContracts1.V1.Orgs.Current.Members.Request.Update(password: password, fullName: fullName, roleId: roleId)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgs.current.members.delete(identityId: self.identityId) }
}
