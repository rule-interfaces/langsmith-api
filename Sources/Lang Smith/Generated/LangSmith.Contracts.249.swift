public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Thread {
    public struct Traces: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V2.Thread {
    public var traces: LangSmith.Path.V2.Thread.Traces { .init(contract: contract, threadId: threadId) }
}

extension LangSmith.Path.V2.Thread.Traces {
    public func list(
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        cursor: String? = nil,
        filter: String? = nil,
        pageSize: Int64? = nil,
        selects: [LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery.Selects]? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadTracesResponseBody {
        try await self.contract.v2.threads.traces.list(
            threadId: self.threadId,
            LangSmithContracts.API.V2.Threads.Traces.Request.ListQuery(
                projectId: projectId,
                cursor: cursor,
                filter: filter,
                pageSize: pageSize,
                selects: selects,
                traceFilter: traceFilter,
                treeFilter: treeFilter
            )
        )
    }
}
