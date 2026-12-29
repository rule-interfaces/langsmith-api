public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Box: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public func box(_ name: String) -> LangSmith.Path.V2.Sandboxes.Box { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Box {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse { try await self.contract.v2.sandboxes.boxes.get(name: self.name) }

    public func update(
        cpuMillicores: Int64? = nil,
        deleteAfterStopSeconds: Int64? = nil,
        fsCapacityBytes: Int64? = nil,
        idleTtlSeconds: Int64? = nil,
        memBytes: Int64? = nil,
        name: String? = nil,
        proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update.StartupCommand? = nil,
        tagValueIds: [String]? = nil,
        vcpus: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse {
        try await self.contract.v2.sandboxes.boxes.update(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update(
                cpuMillicores: cpuMillicores,
                deleteAfterStopSeconds: deleteAfterStopSeconds,
                fsCapacityBytes: fsCapacityBytes,
                idleTtlSeconds: idleTtlSeconds,
                memBytes: memBytes,
                name: name,
                proxyConfig: proxyConfig,
                runConfig: runConfig,
                startupCommand: startupCommand,
                tagValueIds: tagValueIds,
                vcpus: vcpus
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.boxes.delete(name: self.name) }

    public func downloadUrl(
        path: String,
        contentDisposition: String? = nil,
        contentType: String? = nil,
        cspSandbox: Bool? = nil,
        cspSandboxFlags: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSandboxFlags]? = nil,
        cspSourceBundles: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSourceBundles]? = nil,
        expiresInSeconds: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesDownloadURLResponse {
        try await self.contract.v2.sandboxes.boxes.downloadUrl(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl(
                path: path,
                contentDisposition: contentDisposition,
                contentType: contentType,
                cspSandbox: cspSandbox,
                cspSandboxFlags: cspSandboxFlags,
                cspSourceBundles: cspSourceBundles,
                expiresInSeconds: expiresInSeconds
            )
        )
    }

    public func serviceUrl(
        access: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl.Access? = nil,
        embedOrigins: [String]? = nil,
        expiresInSeconds: Int64? = nil,
        port: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesServiceURLResponse {
        try await self.contract.v2.sandboxes.boxes.serviceUrl(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl(access: access, embedOrigins: embedOrigins, expiresInSeconds: expiresInSeconds, port: port)
        )
    }

    public func snapshot(
        name: String,
        checkpoint: String? = nil,
        confirmAllowSnapshotSecretValues: Bool? = nil,
        description: String? = nil,
        dockerImage: String? = nil,
        fsCapacityBytes: Int64? = nil,
        imageConfig: LangSmith.SandboxesSnapshotImageConfig? = nil,
        include: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.Include]? = nil,
        includeMemory: Bool? = nil,
        labels: [String: String]? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.StartupCommand? = nil,
        tag: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotResponse {
        try await self.contract.v2.sandboxes.boxes.snapshot(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot(
                name: name,
                checkpoint: checkpoint,
                confirmAllowSnapshotSecretValues: confirmAllowSnapshotSecretValues,
                description: description,
                dockerImage: dockerImage,
                fsCapacityBytes: fsCapacityBytes,
                imageConfig: imageConfig,
                include: include,
                includeMemory: includeMemory,
                labels: labels,
                runConfig: runConfig,
                startupCommand: startupCommand,
                tag: tag
            )
        ).body
    }

    public func start(discardMemory: Bool? = nil, volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse {
        try await self.contract.v2.sandboxes.boxes.start(name: self.name, LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Start(discardMemory: discardMemory, volumes: volumes)).body
    }

    public func stop() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.boxes.stop(name: self.name) }

    public func snapshotReply(
        name: String,
        checkpoint: String? = nil,
        confirmAllowSnapshotSecretValues: Bool? = nil,
        description: String? = nil,
        dockerImage: String? = nil,
        fsCapacityBytes: Int64? = nil,
        imageConfig: LangSmith.SandboxesSnapshotImageConfig? = nil,
        include: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.Include]? = nil,
        includeMemory: Bool? = nil,
        labels: [String: String]? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.StartupCommand? = nil,
        tag: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders, LangSmith.SandboxesSnapshotResponse> {
        try await self.contract.v2.sandboxes.boxes.snapshot(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot(
                name: name,
                checkpoint: checkpoint,
                confirmAllowSnapshotSecretValues: confirmAllowSnapshotSecretValues,
                description: description,
                dockerImage: dockerImage,
                fsCapacityBytes: fsCapacityBytes,
                imageConfig: imageConfig,
                include: include,
                includeMemory: includeMemory,
                labels: labels,
                runConfig: runConfig,
                startupCommand: startupCommand,
                tag: tag
            )
        )
    }

    public func startReply(
        discardMemory: Bool? = nil,
        volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders, LangSmith.SandboxesSandboxResponse> {
        try await self.contract.v2.sandboxes.boxes.start(name: self.name, LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Start(discardMemory: discardMemory, volumes: volumes))
    }
}
