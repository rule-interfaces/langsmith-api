public import Coder
public import IETF_RFC_3339
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct AccessPolicies: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var accessPolicies: LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.AccessPolicies {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AuthzInternalListAccessPoliciesResponse { try await self.contract.v1.platform.orgs.current.accessPolicies.get() }

    public func create(
        conditionGroups: [LangSmith.AuthzInternalConditionGroup]? = nil,
        description: String? = nil,
        effect: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        roleIds: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicyCreateResponse {
        try await self.contract.v1.platform.orgs.current.accessPolicies.create(
            LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Create(
                conditionGroups: conditionGroups,
                description: description,
                effect: effect,
                expiresAt: expiresAt,
                name: name,
                roleIds: roleIds
            )
        )
    }
}
