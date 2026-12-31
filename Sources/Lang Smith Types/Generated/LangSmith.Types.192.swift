public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxAWSMountStaticAuthConfig: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: LangSmith.SandboxesProxySecretValue
        public var secretAccessKey: LangSmith.SandboxesProxySecretValue
        public var roleArn: String?

        public init(accessKeyId: LangSmith.SandboxesProxySecretValue, secretAccessKey: LangSmith.SandboxesProxySecretValue, roleArn: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
        }
    }
}
