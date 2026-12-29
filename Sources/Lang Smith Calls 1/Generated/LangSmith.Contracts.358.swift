public import Coder
public import IETF_RFC_3339
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct AccessPolicy: Sendable {
        package let contract: LangSmithContracts.API
        package let accessPolicyId: String
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public func accessPolicy(_ accessPolicyId: String) -> LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicy { .init(contract: contract, accessPolicyId: accessPolicyId) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicy {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicy {
        try await self.contract.v1.platform.orgs.current.accessPolicies.get(accessPolicyId: self.accessPolicyId)
    }

    public func update(
        conditionGroups: [LangSmith.AuthzInternalConditionGroup]? = nil,
        description: String? = nil,
        effect: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicy {
        try await self.contract.v1.platform.orgs.current.accessPolicies.update(
            accessPolicyId: self.accessPolicyId,
            LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Update(conditionGroups: conditionGroups, description: description, effect: effect, expiresAt: expiresAt, name: name)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.orgs.current.accessPolicies.delete(accessPolicyId: self.accessPolicyId) }
}
