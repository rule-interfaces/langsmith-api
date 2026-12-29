public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Boxes: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var boxes: LangSmith.Path.V2.Sandboxes.Boxes { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Boxes {
    public func get(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        nameContains: String? = nil,
        status: String? = nil,
        tagValueId: [String]? = nil,
        createdBy: String? = nil,
        label: [String]? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil,
        sortDirection: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxListResponse {
        try await self.contract.v2.sandboxes.boxes.get(
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.GetQuery(
                pageSize: pageSize,
                cursor: cursor,
                limit: limit,
                offset: offset,
                nameContains: nameContains,
                status: status,
                tagValueId: tagValueId,
                createdBy: createdBy,
                label: label,
                sortBy: sortBy,
                sortOrder: sortOrder,
                sortDirection: sortDirection
            )
        )
    }

    public func create(
        accessDelegation: LangSmith.SandboxesAccessDelegation? = nil,
        architecture: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.Architecture? = nil,
        cpuMillicores: Int64? = nil,
        deleteAfterStopSeconds: Int64? = nil,
        envVars: [String: String]? = nil,
        fsCapacityBytes: Int64? = nil,
        idleTtlSeconds: Int64? = nil,
        labels: [String: String]? = nil,
        memBytes: Int64? = nil,
        mountConfig: LangSmith.SandboxesSandboxMountConfig? = nil,
        name: String? = nil,
        nestedVirtualization: Bool? = nil,
        persistent: Bool? = nil,
        preserveMemoryOnStop: Bool? = nil,
        proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
        restoreMemory: Bool? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        snapshot: String? = nil,
        snapshotId: String? = nil,
        snapshotName: String? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.StartupCommand? = nil,
        tagValueIds: [String]? = nil,
        vcpus: Int64? = nil,
        volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse {
        try await self.contract.v2.sandboxes.boxes.create(
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create(
                accessDelegation: accessDelegation,
                architecture: architecture,
                cpuMillicores: cpuMillicores,
                deleteAfterStopSeconds: deleteAfterStopSeconds,
                envVars: envVars,
                fsCapacityBytes: fsCapacityBytes,
                idleTtlSeconds: idleTtlSeconds,
                labels: labels,
                memBytes: memBytes,
                mountConfig: mountConfig,
                name: name,
                nestedVirtualization: nestedVirtualization,
                persistent: persistent,
                preserveMemoryOnStop: preserveMemoryOnStop,
                proxyConfig: proxyConfig,
                restoreMemory: restoreMemory,
                runConfig: runConfig,
                snapshot: snapshot,
                snapshotId: snapshotId,
                snapshotName: snapshotName,
                startupCommand: startupCommand,
                tagValueIds: tagValueIds,
                vcpus: vcpus,
                volumes: volumes
            )
        ).body
    }

    public func createReply(
        accessDelegation: LangSmith.SandboxesAccessDelegation? = nil,
        architecture: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.Architecture? = nil,
        cpuMillicores: Int64? = nil,
        deleteAfterStopSeconds: Int64? = nil,
        envVars: [String: String]? = nil,
        fsCapacityBytes: Int64? = nil,
        idleTtlSeconds: Int64? = nil,
        labels: [String: String]? = nil,
        memBytes: Int64? = nil,
        mountConfig: LangSmith.SandboxesSandboxMountConfig? = nil,
        name: String? = nil,
        nestedVirtualization: Bool? = nil,
        persistent: Bool? = nil,
        preserveMemoryOnStop: Bool? = nil,
        proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
        restoreMemory: Bool? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        snapshot: String? = nil,
        snapshotId: String? = nil,
        snapshotName: String? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.StartupCommand? = nil,
        tagValueIds: [String]? = nil,
        vcpus: Int64? = nil,
        volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders, LangSmith.SandboxesSandboxResponse> {
        try await self.contract.v2.sandboxes.boxes.create(
            LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create(
                accessDelegation: accessDelegation,
                architecture: architecture,
                cpuMillicores: cpuMillicores,
                deleteAfterStopSeconds: deleteAfterStopSeconds,
                envVars: envVars,
                fsCapacityBytes: fsCapacityBytes,
                idleTtlSeconds: idleTtlSeconds,
                labels: labels,
                memBytes: memBytes,
                mountConfig: mountConfig,
                name: name,
                nestedVirtualization: nestedVirtualization,
                persistent: persistent,
                preserveMemoryOnStop: preserveMemoryOnStop,
                proxyConfig: proxyConfig,
                restoreMemory: restoreMemory,
                runConfig: runConfig,
                snapshot: snapshot,
                snapshotId: snapshotId,
                snapshotName: snapshotName,
                startupCommand: startupCommand,
                tagValueIds: tagValueIds,
                vcpus: vcpus,
                volumes: volumes
            )
        )
    }
}
