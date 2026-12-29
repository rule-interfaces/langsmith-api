public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct UserGroup: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public func userGroup(_ userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Orgs.Current.UserGroup { .init(contract: contract, userGroupId: userGroupId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public func get() async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroup { try await self.contract.v1.platform.orgs.current.userGroups.get(userGroupId: self.userGroupId) }

    public func update(description: String? = nil, idpGroupName: String? = nil, idpSyncEnabled: Bool? = nil, name: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UserGroupsUserGroup {
        try await self.contract.v1.platform.orgs.current.userGroups.update(
            userGroupId: self.userGroupId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Request.Update(description: description, idpGroupName: idpGroupName, idpSyncEnabled: idpSyncEnabled, name: name)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.orgs.current.userGroups.delete(userGroupId: self.userGroupId) }
}
