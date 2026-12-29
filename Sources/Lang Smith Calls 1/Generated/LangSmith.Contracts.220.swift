public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Rule.Logs {
    public struct V2: Sendable {
        package let contract: LangSmithContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs.Rule.Logs {
    public var v2: LangSmith.Path.V1.Runs.Rule.Logs.V2 { .init(contract: contract, ruleId: ruleId) }
}

extension LangSmith.Path.V1.Runs.Rule.Logs.V2 {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        backfill: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RuleLogsPaginatedResponse {
        try await self.contract.v1.runs.rules.logs.v2.list(
            ruleId: self.ruleId,
            LangSmithContracts2.V1.Runs.Rules.Logs.V2.Request.ListQuery(limit: limit, cursor: cursor, backfill: backfill, startTime: startTime, endTime: endTime, sessionId: sessionId)
        )
    }
}
