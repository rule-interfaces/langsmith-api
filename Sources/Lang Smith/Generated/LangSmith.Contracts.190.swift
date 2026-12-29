public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes {
    public struct Volumes: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var volumes: LangSmith.Path.V2.Sandboxes.Volumes { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Volumes {
    public func list(pageSize: Int64? = nil, cursor: String? = nil, nameContains: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeListResponse {
        try await self.contract.v2.sandboxes.volumes.list(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.ListQuery(pageSize: pageSize, cursor: cursor, nameContains: nameContains))
    }

    public func create(name: String, sizeBytes: Int64, description: String? = nil, labels: [String: String]? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse {
        try await self.contract.v2.sandboxes.volumes.create(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Create(name: name, sizeBytes: sizeBytes, description: description, labels: labels)).body
    }

    public func createReply(
        name: String,
        sizeBytes: Int64,
        description: String? = nil,
        labels: [String: String]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders, LangSmith.SandboxesVolumeResponse> {
        try await self.contract.v2.sandboxes.volumes.create(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Create(name: name, sizeBytes: sizeBytes, description: description, labels: labels))
    }
}
