public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyAzureAccountKeyConfig: Hashable, Sendable, JSON.Coded {
        public var storageAccount: String
        public var accountKey: LangSmith.SandboxesProxySecretValue

        public init(storageAccount: String, accountKey: LangSmith.SandboxesProxySecretValue) {
            self.storageAccount = storageAccount
            self.accountKey = accountKey
        }
    }
}
