public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfoInfoGetResponse: Hashable, Sendable, JSON.Coded {
        public var batchIngestConfig: LangSmith.InfoBatchIngestConfig?
        public var billingInstallationId: String?
        public var customerInfo: LangSmith.InfoCustomerInfo?
        public var engineGithubWebBaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var gitSha: String?
        public var instanceFlags: JSON?
        public var licenseExpirationTime: String?
        public var sdkVersions: LangSmith.InfoSDKVersions?
        public var version: String?

        public init(
            batchIngestConfig: LangSmith.InfoBatchIngestConfig? = nil,
            billingInstallationId: String? = nil,
            customerInfo: LangSmith.InfoCustomerInfo? = nil,
            engineGithubWebBaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            gitSha: String? = nil,
            instanceFlags: JSON? = nil,
            licenseExpirationTime: String? = nil,
            sdkVersions: LangSmith.InfoSDKVersions? = nil,
            version: String? = nil
        ) {
            self.batchIngestConfig = batchIngestConfig
            self.billingInstallationId = billingInstallationId
            self.customerInfo = customerInfo
            self.engineGithubWebBaseUrl = engineGithubWebBaseUrl
            self.gitSha = gitSha
            self.instanceFlags = instanceFlags
            self.licenseExpirationTime = licenseExpirationTime
            self.sdkVersions = sdkVersions
            self.version = version
        }
    }
}
