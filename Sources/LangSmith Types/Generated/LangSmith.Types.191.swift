public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxAzureMountAccountKeyAuthConfig: Hashable, Sendable, JSON.Coded {
        public var accountKey: LangSmith.SandboxesProxySecretValue

        public init(accountKey: LangSmith.SandboxesProxySecretValue) {
            self.accountKey = accountKey
        }
    }
}
