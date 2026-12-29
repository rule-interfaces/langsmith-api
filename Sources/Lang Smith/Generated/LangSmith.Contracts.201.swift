public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Registry: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public func registry(_ name: String) -> LangSmith.Path.V2.Sandboxes.Registry { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Registry {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryResponse { try await self.contract.v2.sandboxes.registries.get(name: self.name) }

    public func update(
        authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update.AuthType? = nil,
        awsRoleArn: String? = nil,
        name: String? = nil,
        password: String? = nil,
        url: String? = nil,
        username: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryResponse {
        try await self.contract.v2.sandboxes.registries.update(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update(authType: authType, awsRoleArn: awsRoleArn, name: name, password: password, url: url, username: username)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.registries.delete(name: self.name) }
}
