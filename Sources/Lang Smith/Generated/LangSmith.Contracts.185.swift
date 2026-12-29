public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Snapshots: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var snapshots: LangSmith.Path.V2.Sandboxes.Snapshots { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Snapshots {
    public func get(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        nameContains: String? = nil,
        status: String? = nil,
        createdBy: String? = nil,
        label: [String]? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil,
        sortDirection: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotListResponse {
        try await self.contract.v2.sandboxes.snapshots.get(
            LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.GetQuery(
                pageSize: pageSize,
                cursor: cursor,
                limit: limit,
                offset: offset,
                nameContains: nameContains,
                status: status,
                createdBy: createdBy,
                label: label,
                sortBy: sortBy,
                sortOrder: sortOrder,
                sortDirection: sortDirection
            )
        )
    }

    public func create(
        dockerImage: String,
        fsCapacityBytes: Int64,
        name: String,
        architecture: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.Architecture? = nil,
        description: String? = nil,
        labels: [String: String]? = nil,
        nestedVirtualization: Bool? = nil,
        registryId: String? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.StartupCommand? = nil,
        tag: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotResponse {
        try await self.contract.v2.sandboxes.snapshots.create(
            LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create(
                dockerImage: dockerImage,
                fsCapacityBytes: fsCapacityBytes,
                name: name,
                architecture: architecture,
                description: description,
                labels: labels,
                nestedVirtualization: nestedVirtualization,
                registryId: registryId,
                runConfig: runConfig,
                startupCommand: startupCommand,
                tag: tag
            )
        ).body
    }

    public func createReply(
        dockerImage: String,
        fsCapacityBytes: Int64,
        name: String,
        architecture: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.Architecture? = nil,
        description: String? = nil,
        labels: [String: String]? = nil,
        nestedVirtualization: Bool? = nil,
        registryId: String? = nil,
        runConfig: LangSmith.SandboxapiRunConfig? = nil,
        startupCommand: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.StartupCommand? = nil,
        tag: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders, LangSmith.SandboxesSnapshotResponse> {
        try await self.contract.v2.sandboxes.snapshots.create(
            LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create(
                dockerImage: dockerImage,
                fsCapacityBytes: fsCapacityBytes,
                name: name,
                architecture: architecture,
                description: description,
                labels: labels,
                nestedVirtualization: nestedVirtualization,
                registryId: registryId,
                runConfig: runConfig,
                startupCommand: startupCommand,
                tag: tag
            )
        )
    }
}
