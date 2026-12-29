public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesSandboxAzureMountAuthConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesSandboxAzureMountWorkloadIdentityAuthConfig(LangSmith.SandboxesSandboxAzureMountWorkloadIdentityAuthConfig)
        indirect case sandboxesSandboxAzureMountAccountKeyAuthConfig(LangSmith.SandboxesSandboxAzureMountAccountKeyAuthConfig)
        indirect case sandboxesSandboxAzureMountSasAuthConfig(LangSmith.SandboxesSandboxAzureMountSASAuthConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesSandboxAzureMountAuthConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["tenant_id", "client_id"]) {
                    return .sandboxesSandboxAzureMountWorkloadIdentityAuthConfig(try LangSmith.SandboxesSandboxAzureMountWorkloadIdentityAuthConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["account_key"]) {
                    return .sandboxesSandboxAzureMountAccountKeyAuthConfig(try LangSmith.SandboxesSandboxAzureMountAccountKeyAuthConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["sas_token"]) {
                    return .sandboxesSandboxAzureMountSasAuthConfig(try LangSmith.SandboxesSandboxAzureMountSASAuthConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesSandboxAzureMountWorkloadIdentityAuthConfig(let value): try LangSmith.SandboxesSandboxAzureMountWorkloadIdentityAuthConfig.coder.json(value)
                case .sandboxesSandboxAzureMountAccountKeyAuthConfig(let value): try LangSmith.SandboxesSandboxAzureMountAccountKeyAuthConfig.coder.json(value)
                case .sandboxesSandboxAzureMountSasAuthConfig(let value): try LangSmith.SandboxesSandboxAzureMountSASAuthConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
