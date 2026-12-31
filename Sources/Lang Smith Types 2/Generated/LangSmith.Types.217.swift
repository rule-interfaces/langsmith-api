public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingS3Config: Hashable, Sendable, JSON.Coded {
        public var includeBucketInPrefix: Bool
        public var prefix: String
        public var awsRoleArn: String?
        public var bucketName: String?
        public var configKwargsS3: LangSmith.ListingBotocoreS3Config?
        public var endpointUrl: String?
        public var region: String?
        public var s3AdditionalKwargs: JSON?

        public init(
            includeBucketInPrefix: Bool,
            prefix: String,
            awsRoleArn: String? = nil,
            bucketName: String? = nil,
            configKwargsS3: LangSmith.ListingBotocoreS3Config? = nil,
            endpointUrl: String? = nil,
            region: String? = nil,
            s3AdditionalKwargs: JSON? = nil
        ) {
            self.includeBucketInPrefix = includeBucketInPrefix
            self.prefix = prefix
            self.awsRoleArn = awsRoleArn
            self.bucketName = bucketName
            self.configKwargsS3 = configKwargsS3
            self.endpointUrl = endpointUrl
            self.region = region
            self.s3AdditionalKwargs = s3AdditionalKwargs
        }
    }
}
