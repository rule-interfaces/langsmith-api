public import Coder
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Threads {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Threads {
    public var query: LangSmith.Path.V2.Threads.Query { .init(contract: contract) }
}

extension LangSmith.Path.V2.Threads.Query {
    public func callAsFunction(
        aiSearch: String? = nil,
        cursor: String? = nil,
        filter: String? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        semFilter: String? = nil,
        threadFilter: String? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadsResponseBody {
        try await self.contract.v2.threads.query(
            LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                filter: filter,
                maxStartTime: maxStartTime,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectId: projectId,
                semFilter: semFilter,
                threadFilter: threadFilter,
                traceFilter: traceFilter,
                treeFilter: treeFilter
            )
        )
    }

    public func stream(
        aiSearch: String? = nil,
        cursor: String? = nil,
        filter: String? = nil,
        maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        semFilter: String? = nil,
        threadFilter: String? = nil,
        traceFilter: String? = nil,
        treeFilter: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.SharedSSEEvent, LangSmith.Failure> {
        try await self.contract.v2.threads.query.stream(
            LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction(
                aiSearch: aiSearch,
                cursor: cursor,
                filter: filter,
                maxStartTime: maxStartTime,
                minStartTime: minStartTime,
                pageSize: pageSize,
                projectId: projectId,
                semFilter: semFilter,
                threadFilter: threadFilter,
                traceFilter: traceFilter,
                treeFilter: treeFilter
            )
        )
    }
}
