public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiMountCacheSpec: Hashable, Sendable, JSON.Coded {
        public var maxSizeBytes: Int64?
        public var writebackSeconds: Int64?

        public init(maxSizeBytes: Int64? = nil, writebackSeconds: Int64? = nil) {
            self.maxSizeBytes = maxSizeBytes
            self.writebackSeconds = writebackSeconds
        }
    }
}
