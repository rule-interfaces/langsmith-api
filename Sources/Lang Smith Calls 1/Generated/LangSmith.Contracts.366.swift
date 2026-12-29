public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public struct AccessPolicy: Sendable {
        package let contract: LangSmithContracts.API
        package let userGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup {
    public func accessPolicy(_ accessPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.AccessPolicy {
        .init(contract: contract, userGroupId: userGroupId, accessPolicyId: accessPolicyId)
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.UserGroup.AccessPolicy {
    public func delete(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.orgs.current.userGroups.accessPolicies.delete(
            userGroupId: self.userGroupId,
            accessPolicyId: self.accessPolicyId,
            LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Request.DeleteQuery(workspaceId: workspaceId)
        )
    }
}
