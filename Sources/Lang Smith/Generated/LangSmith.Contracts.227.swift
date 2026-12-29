public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2 {
    public struct Sandbox: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2 {
    public func sandbox(_ sandboxId: String) -> LangSmith.Path.V2.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox {
    public func glob(limit: Int64? = nil, path: String? = nil, pattern: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesGlobResponse {
        try await self.contract.v2.sandboxes.glob(sandboxId: self.sandboxId, LangSmithContracts.API.V2.Sandboxes.Request.Glob(limit: limit, path: path, pattern: pattern))
    }

    public func grep(glob: String? = nil, limit: Int64? = nil, path: String? = nil, pattern: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesGrepResponse {
        try await self.contract.v2.sandboxes.grep(sandboxId: self.sandboxId, LangSmithContracts.API.V2.Sandboxes.Request.Grep(glob: glob, limit: limit, path: path, pattern: pattern))
    }

    public func upload(
        _ query: LangSmithContracts.API.V2.Sandboxes.Request.UploadQuery,
        _ request: LangSmithContracts.API.V2.Sandboxes.Request.Upload
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesUploadResponse {
        try await self.contract.v2.sandboxes.upload(sandboxId: self.sandboxId, query, request)
    }
}
