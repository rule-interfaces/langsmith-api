public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes {
    public struct Volume: Sendable {
        package let contract: LangSmithContracts.API
        package let volume: String
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public func volume(_ volume: String) -> LangSmith.Path.V2.Sandboxes.Volume { .init(contract: contract, volume: volume) }
}

extension LangSmith.Path.V2.Sandboxes.Volume {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse { try await self.contract.v2.sandboxes.volumes.get(volume: self.volume) }

    public func update(description: String? = nil, labels: [String: String]? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse {
        try await self.contract.v2.sandboxes.volumes.update(volume: self.volume, LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Update(description: description, labels: labels))
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.volumes.delete(volume: self.volume) }

    public func clone(name: String, description: String? = nil, labels: [String: String]? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse {
        try await self.contract.v2.sandboxes.volumes.clone(volume: self.volume, LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Clone(name: name, description: description, labels: labels)).body
    }

    public func cloneReply(
        name: String,
        description: String? = nil,
        labels: [String: String]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders, LangSmith.SandboxesVolumeResponse> {
        try await self.contract.v2.sandboxes.volumes.clone(volume: self.volume, LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Clone(name: name, description: description, labels: labels))
    }
}
