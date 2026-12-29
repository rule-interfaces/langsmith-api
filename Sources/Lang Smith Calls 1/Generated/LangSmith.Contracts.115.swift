public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Secrets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var secrets: LangSmith.Path.V1.Workspaces.Current.Secrets { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Secrets {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(includeConfigs: Bool? = nil) async throws(LangSmith.Failure) -> [LangSmith.WorkspaceSecret] {
        try await self.contract.v1.workspaces.current.secrets.list(LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.ListQuery(includeConfigs: includeConfigs))
    }

    public func create(_ request: [LangSmith.SecretUpsert]) async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.workspaces.current.secrets.create(request) }
}
