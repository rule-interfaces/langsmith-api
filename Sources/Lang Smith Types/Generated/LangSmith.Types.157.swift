public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingBulkExportDestination: Hashable, Sendable, JSON.Coded {
        public var config: LangSmith.ListingS3Config
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var credentialsKeys: [String]
        public let destinationType: LangSmith.ListingBulkExportDestination.DestinationType
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            config: LangSmith.ListingS3Config,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialsKeys: [String],
            displayName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.config = config
            self.createdAt = createdAt
            self.credentialsKeys = credentialsKeys
            self.displayName = displayName
            self.id = id
            self.tenantId = tenantId
            self.updatedAt = updatedAt
            self.destinationType = .s3
        }

        private init(
            config: LangSmith.ListingS3Config,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialsKeys: [String],
            destinationType: LangSmith.ListingBulkExportDestination.DestinationType,
            displayName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.config = config
            self.createdAt = createdAt
            self.credentialsKeys = credentialsKeys
            self.destinationType = destinationType
            self.displayName = displayName
            self.id = id
            self.tenantId = tenantId
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.ListingBulkExportDestination.DestinationType {
    public var description: String { rawValue }
}

extension LangSmith.ListingBulkExportDestination {
    public enum DestinationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
