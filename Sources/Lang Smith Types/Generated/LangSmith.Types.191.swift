public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxAzureMountAccountKeyAuthConfig: Hashable, Sendable, JSON.Coded {
        public var accountKey: LangSmith.SandboxesProxySecretValue

        public init(accountKey: LangSmith.SandboxesProxySecretValue) {
            self.accountKey = accountKey
        }
    }
}
