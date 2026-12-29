public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Rules {
    public struct Trigger: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Rules {
    public var trigger: LangSmith.Path.V1.Runs.Rules.Trigger { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Rules.Trigger {
    public func callAsFunction(ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.runs.rules.trigger(LangSmithContracts2.V1.Runs.Rules.Trigger.RequestValues.CallAsFunction(ruleIds: ruleIds, datasetId: datasetId))
    }
}
