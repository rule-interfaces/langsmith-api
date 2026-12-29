public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiAzureBlobMountSpec: Hashable, Sendable, JSON.Coded {
        public var container: String
        public var storageAccount: String
        public var prefix: String?

        public init(container: String, storageAccount: String, prefix: String? = nil) {
            self.container = container
            self.storageAccount = storageAccount
            self.prefix = prefix
        }
    }
}
