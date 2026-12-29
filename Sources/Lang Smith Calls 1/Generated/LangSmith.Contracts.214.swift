public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs.Group {
    public struct Stats: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Group {
    public var stats: LangSmith.Path.V1.Runs.Group.Stats { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Group.Stats {
    public func callAsFunction(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        filter: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RunGroupStats {
        try await self.contract.v1.runs.group.stats(
            LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction(sessionId: sessionId, filter: filter, startTime: startTime, endTime: endTime, offset: offset, limit: limit)
        )
    }
}
