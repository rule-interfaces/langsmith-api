public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Platform {
    public struct GatewayPolicies: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Platform {
    public var gatewayPolicies: LangSmith.Path.V2.Platform.GatewayPolicies { .init(contract: contract) }
}

extension LangSmith.Path.V2.Platform.GatewayPolicies {
    public func list(
        policyType: LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery.PolicyType? = nil,
        subjectMatcherKey: String? = nil,
        subjectMatcherValue: String? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesListGatewayPoliciesResponse {
        try await self.contract.v2.platform.gatewayPolicies.list(
            LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery(
                policyType: policyType,
                subjectMatcherKey: subjectMatcherKey,
                subjectMatcherValue: subjectMatcherValue,
                pageSize: pageSize,
                cursor: cursor
            )
        )
    }
}
