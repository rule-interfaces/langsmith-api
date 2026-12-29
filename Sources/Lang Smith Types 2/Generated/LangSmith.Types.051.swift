public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExportDestinationS3Config: Hashable, Sendable, JSON.Coded {
        public var endpointUrl: String?
        public var prefix: String?
        public var bucketName: String?
        public var region: String?
        public var s3AdditionalKwargs: JSON?
        public var configKwargsS3: LangSmith.BotocoreS3Config?
        public var includeBucketInPrefix: Bool?
        public var awsRoleArn: String?
        public var gcpWorkloadIdentityProvider: String?
        public var gcpServiceAccountEmail: String?
        public var outboundIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            endpointUrl: String? = nil,
            prefix: String? = nil,
            bucketName: String? = nil,
            region: String? = nil,
            s3AdditionalKwargs: JSON? = nil,
            configKwargsS3: LangSmith.BotocoreS3Config? = nil,
            includeBucketInPrefix: Bool? = nil,
            awsRoleArn: String? = nil,
            gcpWorkloadIdentityProvider: String? = nil,
            gcpServiceAccountEmail: String? = nil,
            outboundIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.endpointUrl = endpointUrl
            self.prefix = prefix
            self.bucketName = bucketName
            self.region = region
            self.s3AdditionalKwargs = s3AdditionalKwargs
            self.configKwargsS3 = configKwargsS3
            self.includeBucketInPrefix = includeBucketInPrefix
            self.awsRoleArn = awsRoleArn
            self.gcpWorkloadIdentityProvider = gcpWorkloadIdentityProvider
            self.gcpServiceAccountEmail = gcpServiceAccountEmail
            self.outboundIdentityId = outboundIdentityId
        }
    }
}
