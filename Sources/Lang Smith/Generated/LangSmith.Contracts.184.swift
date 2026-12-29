public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Registries: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var registries: LangSmith.Path.V2.Sandboxes.Registries { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Registries {
    public func get(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        nameContains: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryListResponse {
        try await self.contract.v2.sandboxes.registries.get(
            LangSmithContracts.API.V2.Sandboxes.Registries.Request.GetQuery(pageSize: pageSize, cursor: cursor, limit: limit, offset: offset, nameContains: nameContains)
        )
    }

    public func create(
        name: String,
        url: String,
        authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.AuthType? = nil,
        awsRoleArn: String? = nil,
        password: String? = nil,
        username: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryResponse {
        try await self.contract.v2.sandboxes.registries.create(
            LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create(name: name, url: url, authType: authType, awsRoleArn: awsRoleArn, password: password, username: username)
        ).body
    }

    public func createReply(
        name: String,
        url: String,
        authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.AuthType? = nil,
        awsRoleArn: String? = nil,
        password: String? = nil,
        username: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders, LangSmith.SandboxesRegistryResponse> {
        try await self.contract.v2.sandboxes.registries.create(
            LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create(name: name, url: url, authType: authType, awsRoleArn: awsRoleArn, password: password, username: username)
        )
    }
}
