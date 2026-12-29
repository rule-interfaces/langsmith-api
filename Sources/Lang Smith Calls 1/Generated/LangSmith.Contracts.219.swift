public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Rule {
    public struct Logs: Sendable {
        package let contract: LangSmithContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs.Rule {
    public var logs: LangSmith.Path.V1.Runs.Rule.Logs { .init(contract: contract, ruleId: ruleId) }
}

extension LangSmith.Path.V1.Runs.Rule.Logs {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.RuleLog] {
        try await self.contract.v1.runs.rules.logs.list(
            ruleId: self.ruleId,
            LangSmithContracts2.V1.Runs.Rules.Logs.Request.ListQuery(limit: limit, offset: offset, startTime: startTime, endTime: endTime, sessionId: sessionId)
        )
    }
}
