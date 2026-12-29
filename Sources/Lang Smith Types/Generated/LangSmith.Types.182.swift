public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesSandboxGCPMountAuthConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesSandboxGcpMountWorkloadIdentityAuthConfig(LangSmith.SandboxesSandboxGCPMountWorkloadIdentityAuthConfig)
        indirect case sandboxesSandboxGcpMountServiceAccountAuthConfig(LangSmith.SandboxesSandboxGCPMountServiceAccountAuthConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesSandboxGCPMountAuthConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["workload_identity_provider"]) {
                    return .sandboxesSandboxGcpMountWorkloadIdentityAuthConfig(try LangSmith.SandboxesSandboxGCPMountWorkloadIdentityAuthConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["service_account_json"]) {
                    return .sandboxesSandboxGcpMountServiceAccountAuthConfig(try LangSmith.SandboxesSandboxGCPMountServiceAccountAuthConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesSandboxGcpMountWorkloadIdentityAuthConfig(let value): try LangSmith.SandboxesSandboxGCPMountWorkloadIdentityAuthConfig.coder.json(value)
                case .sandboxesSandboxGcpMountServiceAccountAuthConfig(let value): try LangSmith.SandboxesSandboxGCPMountServiceAccountAuthConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
