public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox {
    public struct Download: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var download: LangSmith.Path.V2.Sandbox.Download { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Download {
    public func get(
        _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery,
        _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders
    ) async throws(LangSmith.Failure) -> [Byte] {
        try await self.contract.v2.sandboxes.download.get(sandboxId: self.sandboxId, query, headers).body
    }

    public func head(
        _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery,
        _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders
    ) async throws(LangSmith.Failure) {
        _ = try await self.contract.v2.sandboxes.download.head(sandboxId: self.sandboxId, query, headers)
    }

    public func getReply(
        _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery,
        _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.v2.sandboxes.download.get(sandboxId: self.sandboxId, query, headers)
    }

    public func headReply(
        _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery,
        _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.sandboxes.download.head(sandboxId: self.sandboxId, query, headers)
    }
}
