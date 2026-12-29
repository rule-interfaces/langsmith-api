public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct GatewayPolicy: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform {
    public func gatewayPolicy(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.GatewayPolicy { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Platform.GatewayPolicy {
    public func get() async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord { try await self.contract.v1.platform.gatewayPolicies.get(id: self.id) }

    public func update(
        action: String? = nil,
        config: JSON? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        priority: Int64? = nil,
        subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord {
        try await self.contract.v1.platform.gatewayPolicies.update(
            id: self.id,
            LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Update(
                action: action,
                config: config,
                description: description,
                enabled: enabled,
                name: name,
                priority: priority,
                subjectMatchers: subjectMatchers
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.gatewayPolicies.delete(id: self.id) }
}
