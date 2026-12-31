public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum SandboxesProxyAWSConfig: Hashable, Sendable, JSON.Coded {
        indirect case sandboxesProxyAwsRoleConfig(LangSmith.SandboxesProxyAWSRoleConfig)
        indirect case sandboxesProxyAwsStaticConfig(LangSmith.SandboxesProxyAWSStaticConfig)
        case other(JSON)
    }
}

extension LangSmith.SandboxesProxyAWSConfig {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["access_key_id", "secret_access_key"]) {
                    return .sandboxesProxyAwsStaticConfig(try LangSmith.SandboxesProxyAWSStaticConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["role_arn"]) { return .sandboxesProxyAwsRoleConfig(try LangSmith.SandboxesProxyAWSRoleConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sandboxesProxyAwsRoleConfig(let value): try LangSmith.SandboxesProxyAWSRoleConfig.coder.json(value)
                case .sandboxesProxyAwsStaticConfig(let value): try LangSmith.SandboxesProxyAWSStaticConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
