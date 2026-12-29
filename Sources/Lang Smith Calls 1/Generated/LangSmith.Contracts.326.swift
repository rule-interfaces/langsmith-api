public import JSON
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct GatewayPolicies: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var gatewayPolicies: LangSmith.Path.V1.Platform.GatewayPolicies { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.GatewayPolicies {
    public func list(
        policyType: String? = nil,
        subjectMatcherKey: String? = nil,
        subjectMatcherValue: String? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.GatewayPoliciesGatewayPolicyRecord] {
        try await self.contract.v1.platform.gatewayPolicies.list(
            LangSmithContracts4.V1.Platform.GatewayPolicies.Request.ListQuery(policyType: policyType, subjectMatcherKey: subjectMatcherKey, subjectMatcherValue: subjectMatcherValue)
        )
    }

    public func create(
        action: String? = nil,
        config: JSON? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        policyType: String? = nil,
        priority: Int64? = nil,
        subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord {
        try await self.contract.v1.platform.gatewayPolicies.create(
            LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Create(
                action: action,
                config: config,
                description: description,
                enabled: enabled,
                name: name,
                policyType: policyType,
                priority: priority,
                subjectMatchers: subjectMatchers
            )
        )
    }
}
