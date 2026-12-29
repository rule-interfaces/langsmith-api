public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Rule {
    public struct LastApplied: Sendable {
        package let contract: LangSmithContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs.Rule {
    public var lastApplied: LangSmith.Path.V1.Runs.Rule.LastApplied { .init(contract: contract, ruleId: ruleId) }
}

extension LangSmith.Path.V1.Runs.Rule.LastApplied {
    public func get(backfill: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.RuleLog {
        try await self.contract.v1.runs.rules.lastApplied.get(ruleId: self.ruleId, LangSmithContracts2.V1.Runs.Rules.LastApplied.Request.GetQuery(backfill: backfill))
    }
}
