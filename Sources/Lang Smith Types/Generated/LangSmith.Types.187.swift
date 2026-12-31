public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesProxyAzureConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesProxyAzureWorkloadIdentityConfig(LangSmith.SandboxesProxyAzureWorkloadIdentityConfig)
        indirect case sandboxesProxyAzureAccountKeyConfig(LangSmith.SandboxesProxyAzureAccountKeyConfig)
        indirect case sandboxesProxyAzureSasConfig(LangSmith.SandboxesProxyAzureSASConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesProxyAzureConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["tenant_id", "client_id"]) {
                    return .sandboxesProxyAzureWorkloadIdentityConfig(try LangSmith.SandboxesProxyAzureWorkloadIdentityConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["storage_account", "account_key"]) {
                    return .sandboxesProxyAzureAccountKeyConfig(try LangSmith.SandboxesProxyAzureAccountKeyConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["storage_account", "sas_token"]) { return .sandboxesProxyAzureSasConfig(try LangSmith.SandboxesProxyAzureSASConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesProxyAzureWorkloadIdentityConfig(let value): try LangSmith.SandboxesProxyAzureWorkloadIdentityConfig.coder.json(value)
                case .sandboxesProxyAzureAccountKeyConfig(let value): try LangSmith.SandboxesProxyAzureAccountKeyConfig.coder.json(value)
                case .sandboxesProxyAzureSasConfig(let value): try LangSmith.SandboxesProxyAzureSASConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
