public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct Identity: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public func identity(_ identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Identity {
        .init(contract: contract, userGroupId: userGroupId, identityId: identityId)
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.Identity {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.orgs.current.userGroups.members.delete(userGroupId: self.userGroupId, identityId: self.identityId) }
}
