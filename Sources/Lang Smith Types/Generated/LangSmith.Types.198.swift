public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyAzureSASConfig: Hashable, Sendable, JSON.Coded {
        public var storageAccount: String
        public var sasToken: LangSmith.SandboxesProxySecretValue

        public init(storageAccount: String, sasToken: LangSmith.SandboxesProxySecretValue) {
            self.storageAccount = storageAccount
            self.sasToken = sasToken
        }
    }
}
