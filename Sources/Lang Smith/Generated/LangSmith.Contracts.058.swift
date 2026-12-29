public import Coder
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet {
    public struct Threads: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var threads: LangSmith.Path.V1.Fleet.Threads { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Threads {
    public func list(
        agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil,
        status: LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Status? = nil,
        isPinned: Bool? = nil,
        testRun: Bool? = nil,
        include: LangSmith.Joined<LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Include>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsListThreadsResponse {
        try await self.contract.v1.fleet.threads.list(
            LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery(agentId: agentId, pageSize: pageSize, cursor: cursor, status: status, isPinned: isPinned, testRun: testRun, include: include)
        )
    }

    public func create(
        agentId: String? = nil,
        ifExists: LangSmithContracts4.V1.Fleet.Threads.Request.Create.IfExists? = nil,
        metadata: JSON? = nil,
        options: LangSmith.ThreadsCreateThreadOptions? = nil,
        threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadsThread {
        try await self.contract.v1.fleet.threads.create(
            LangSmithContracts4.V1.Fleet.Threads.Request.Create(agentId: agentId, ifExists: ifExists, metadata: metadata, options: options, threadId: threadId)
        )
    }
}
