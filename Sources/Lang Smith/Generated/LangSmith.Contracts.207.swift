public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V2.Threads {
    public struct Stats: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Threads {
    public var stats: LangSmith.Path.V2.Threads.Stats { .init(contract: contract) }
}

extension LangSmith.Path.V2.Threads.Stats {
    public func callAsFunction(
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        select: [LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction.Select],
        filter: String? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        stride: LangSmith.QueryStrideRequestBody? = nil,
        threadFilter: String? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadStatsResponseBody {
        try await self.contract.v2.threads.stats(
            LangSmithContracts.API.V2.Threads.Stats.RequestValues.CallAsFunction(
                projectId: projectId,
                select: select,
                filter: filter,
                maxStartTime: maxStartTime,
                minStartTime: minStartTime,
                stride: stride,
                threadFilter: threadFilter,
                traceFilter: traceFilter,
                treeFilter: treeFilter
            )
        )
    }
}
