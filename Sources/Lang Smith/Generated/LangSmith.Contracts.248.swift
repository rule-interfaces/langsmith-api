public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Thread {
    public struct Share: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V2.Thread {
    public var share: LangSmith.Path.V2.Thread.Share { .init(contract: contract, threadId: threadId) }
}

extension LangSmith.Path.V2.Thread.Share {
    public func get(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ThreadshareShareTokenResponseBody {
        try await self.contract.v2.threads.share.get(threadId: self.threadId, LangSmithContracts.API.V2.Threads.Share.Request.GetQuery(projectId: projectId))
    }

    public func create(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ThreadshareShareTokenResponseBody {
        try await self.contract.v2.threads.share.create(threadId: self.threadId, LangSmithContracts.API.V2.Threads.Share.Request.Create(projectId: projectId))
    }

    public func delete(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) {
        try await self.contract.v2.threads.share.delete(threadId: self.threadId, LangSmithContracts.API.V2.Threads.Share.Request.DeleteQuery(projectId: projectId))
    }
}
