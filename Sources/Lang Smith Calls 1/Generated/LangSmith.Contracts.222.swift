public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs {
    public struct Thread: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V1.Runs {
    public func thread(_ threadId: String) -> LangSmith.Path.V1.Runs.Thread { .init(contract: contract, threadId: threadId) }
}

extension LangSmith.Path.V1.Runs.Thread {
    public func get(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        select: [LangSmithContracts2.V1.Runs.Threads.Request.GetQuery.Select]? = nil,
        variables: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ThreadPreviewResponse {
        try await self.contract.v1.runs.threads.get(threadId: self.threadId, LangSmithContracts2.V1.Runs.Threads.Request.GetQuery(sessionId: sessionId, select: select, variables: variables))
    }
}
