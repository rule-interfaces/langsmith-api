public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiMountEncryptionSpec: Hashable, Sendable, JSON.Coded {
        public var kmsKey: String

        public init(kmsKey: String) {
            self.kmsKey = kmsKey
        }
    }
}
