public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Secret: Sendable {
        package let contract: LangSmithContracts.API
        package let key: String
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public func secret(_ key: String) -> LangSmith.Path.V1.Workspaces.Current.Secret { .init(contract: contract, key: key) }
}

extension LangSmith.Path.V1.Workspaces.Current.Secret {
    public func replace(value: String? = nil, configs: [LangSmith.SecretConfigInput]? = nil) async throws(LangSmith.Failure) -> LangSmith.WorkspaceSecret {
        try await self.contract.v1.workspaces.current.secrets.replace(key: self.key, LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.Replace(value: value, configs: configs)).body
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.workspaces.current.secrets.delete(key: self.key) }

    public func replaceReply(
        value: String? = nil,
        configs: [LangSmith.SecretConfigInput]? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders, LangSmith.WorkspaceSecret> {
        try await self.contract.v1.workspaces.current.secrets.replace(key: self.key, LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.Replace(value: value, configs: configs))
    }
}
