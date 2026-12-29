public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ServiceAccount {
    public struct Rule: Sendable {
        package let contract: LangSmithContracts.API
        package let serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ServiceAccount {
    public func rule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ServiceAccount.Rule { .init(contract: contract, serviceAccountId: serviceAccountId, ruleId: ruleId) }
}

extension LangSmith.Path.V1.ServiceAccount.Rule {
    public func get() async throws(LangSmith.Failure) -> LangSmith.FederationRule {
        try await self.contract.v1.serviceAccounts.federationRules.get(serviceAccountId: self.serviceAccountId, ruleId: self.ruleId)
    }

    public func update(displayName: String? = nil, isEnabled: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.FederationRule {
        try await self.contract.v1.serviceAccounts.federationRules.update(
            serviceAccountId: self.serviceAccountId,
            ruleId: self.ruleId,
            LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Update(displayName: displayName, isEnabled: isEnabled)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.serviceAccounts.federationRules.delete(serviceAccountId: self.serviceAccountId, ruleId: self.ruleId) }
}
