public import Form
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet {
    public struct Thread: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V1.Fleet {
    public func thread(_ threadId: String) -> LangSmith.Path.V1.Fleet.Thread { .init(contract: contract, threadId: threadId) }
}

extension LangSmith.Path.V1.Fleet.Thread {
    public func get(include: LangSmith.Joined<String>? = nil, select: LangSmith.Joined<String>? = nil) async throws(LangSmith.Failure) -> LangSmith.ThreadsThreadDetail {
        try await self.contract.v1.fleet.threads.get(threadId: self.threadId, LangSmithContracts4.V1.Fleet.Threads.Request.GetQuery(include: include, select: select))
    }

    public func update(metadata: LangSmith.ThreadsUpdateThreadMetadata? = nil, title: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ThreadsUpdateThreadResponse {
        try await self.contract.v1.fleet.threads.update(threadId: self.threadId, LangSmithContracts4.V1.Fleet.Threads.Request.Update(metadata: metadata, title: title))
    }

    public func sandboxActivation() async throws(LangSmith.Failure) -> LangSmith.ThreadsSandboxRef { try await self.contract.v1.fleet.threads.sandboxActivation(threadId: self.threadId) }
}
