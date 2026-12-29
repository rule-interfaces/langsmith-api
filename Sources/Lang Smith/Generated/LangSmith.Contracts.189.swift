public import Coder
public import IETF_RFC_3339
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.Usage {
    public struct Costs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes.Usage {
    public var costs: LangSmith.Path.V2.Sandboxes.Usage.Costs { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Usage.Costs {
    public func list(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        resourceType: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.ResourceType? = nil,
        resourceIds: [String]? = nil,
        pageSize: Int64? = nil,
        granularity: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.Granularity? = nil,
        cursor: String? = nil,
        includeTotals: Bool? = nil,
        includeDaily: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxUsageCostsResponse {
        try await self.contract.v2.sandboxes.usage.costs.list(
            LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery(
                startTime: startTime,
                endTime: endTime,
                resourceType: resourceType,
                resourceIds: resourceIds,
                pageSize: pageSize,
                granularity: granularity,
                cursor: cursor,
                includeTotals: includeTotals,
                includeDaily: includeDaily
            )
        )
    }
}
