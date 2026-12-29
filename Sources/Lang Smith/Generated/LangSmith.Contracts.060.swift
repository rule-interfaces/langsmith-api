public import Coder
public import IETF_RFC_3339
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet.Usage {
    public struct Agents: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet.Usage {
    public var agents: LangSmith.Path.V1.Fleet.Usage.Agents { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Usage.Agents {
    public func list(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        pageSize: Int64? = nil,
        cursor: String? = nil,
        sortBy: LangSmithContracts4.V1.Fleet.Usage.Agents.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts4.V1.Fleet.Usage.Agents.Request.ListQuery.SortOrder? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UsageAgentUsagePage {
        try await self.contract.v1.fleet.usage.agents.list(
            LangSmithContracts4.V1.Fleet.Usage.Agents.Request.ListQuery(startTime: startTime, endTime: endTime, pageSize: pageSize, cursor: cursor, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}
