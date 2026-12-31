public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1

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
    public func get(path: String, range: String? = nil) async throws(LangSmith.Failure) -> [Byte] {
        try await self.contract.v2.sandboxes.download.get(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery(path: path),
            LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders(range: range)
        ).body
    }

    public func head(path: String, range: String? = nil) async throws(LangSmith.Failure) {
        _ = try await self.contract.v2.sandboxes.download.head(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery(path: path),
            LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders(range: range)
        )
    }

    public func getReply(path: String, range: String? = nil) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.v2.sandboxes.download.get(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery(path: path),
            LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders(range: range)
        )
    }

    public func headReply(path: String, range: String? = nil) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.sandboxes.download.head(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery(path: path),
            LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders(range: range)
        )
    }
}
