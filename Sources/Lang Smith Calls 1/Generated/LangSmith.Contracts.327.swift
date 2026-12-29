import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.GatewayPolicies {
    public struct Search: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.GatewayPolicies {
    public var search: LangSmith.Path.V1.Platform.GatewayPolicies.Search { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.GatewayPolicies.Search {
    public func callAsFunction(
        policyType: String? = nil,
        subjectMatcherKey: String? = nil,
        subjectMatcherValues: [String]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.GatewayPoliciesGatewayPolicyRecord] {
        try await self.contract.v1.platform.gatewayPolicies.search(
            LangSmithContracts4.V1.Platform.GatewayPolicies.Search.RequestValues.CallAsFunction(
                policyType: policyType,
                subjectMatcherKey: subjectMatcherKey,
                subjectMatcherValues: subjectMatcherValues
            )
        )
    }
}
