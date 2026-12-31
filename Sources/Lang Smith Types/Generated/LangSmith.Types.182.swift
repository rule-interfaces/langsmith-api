public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesSandboxAWSMountAuthConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesSandboxAwsMountRoleAuthConfig(LangSmith.SandboxesSandboxAWSMountRoleAuthConfig)
        indirect case sandboxesSandboxAwsMountStaticAuthConfig(LangSmith.SandboxesSandboxAWSMountStaticAuthConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesSandboxAWSMountAuthConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["access_key_id", "secret_access_key"]) {
                    return .sandboxesSandboxAwsMountStaticAuthConfig(try LangSmith.SandboxesSandboxAWSMountStaticAuthConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["role_arn"]) { return .sandboxesSandboxAwsMountRoleAuthConfig(try LangSmith.SandboxesSandboxAWSMountRoleAuthConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesSandboxAwsMountRoleAuthConfig(let value): try LangSmith.SandboxesSandboxAWSMountRoleAuthConfig.coder.json(value)
                case .sandboxesSandboxAwsMountStaticAuthConfig(let value): try LangSmith.SandboxesSandboxAWSMountStaticAuthConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
