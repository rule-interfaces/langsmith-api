public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesProxyGCPConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesProxyGcpWorkloadIdentityConfig(LangSmith.SandboxesProxyGCPWorkloadIdentityConfig)
        indirect case sandboxesProxyGcpServiceAccountConfig(LangSmith.SandboxesProxyGCPServiceAccountConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesProxyGCPConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["workload_identity_provider"]) {
                    return .sandboxesProxyGcpWorkloadIdentityConfig(try LangSmith.SandboxesProxyGCPWorkloadIdentityConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["service_account_json"]) {
                    return .sandboxesProxyGcpServiceAccountConfig(try LangSmith.SandboxesProxyGCPServiceAccountConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesProxyGcpWorkloadIdentityConfig(let value): try LangSmith.SandboxesProxyGCPWorkloadIdentityConfig.coder.json(value)
                case .sandboxesProxyGcpServiceAccountConfig(let value): try LangSmith.SandboxesProxyGCPServiceAccountConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
