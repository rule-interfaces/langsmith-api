public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiGCSMountSpec: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var location: String?
        public var prefix: String?

        public init(bucket: String, location: String? = nil, prefix: String? = nil) {
            self.bucket = bucket
            self.location = location
            self.prefix = prefix
        }
    }
}
