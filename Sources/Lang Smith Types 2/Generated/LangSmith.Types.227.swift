public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiS3MountSpec: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var region: String
        public var endpointUrl: String?
        public var pathStyle: Bool?
        public var prefix: String?

        public init(bucket: String, region: String, endpointUrl: String? = nil, pathStyle: Bool? = nil, prefix: String? = nil) {
            self.bucket = bucket
            self.region = region
            self.endpointUrl = endpointUrl
            self.pathStyle = pathStyle
            self.prefix = prefix
        }
    }
}
