public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Workspaces.Current {
    public struct Secrets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Workspaces.Current {
    public var secrets: LangSmith.Path.V2.Workspaces.Current.Secrets { .init(contract: contract) }
}

extension LangSmith.Path.V2.Workspaces.Current.Secrets {
    public func list(pageSize: Int64? = nil, cursor: String? = nil, includeConfigs: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.WorkspacesListSecretsResponse {
        try await self.contract.v2.workspaces.current.secrets.list(
            LangSmithContracts.API.V2.Workspaces.Current.Secrets.Request.ListQuery(pageSize: pageSize, cursor: cursor, includeConfigs: includeConfigs)
        )
    }
}
