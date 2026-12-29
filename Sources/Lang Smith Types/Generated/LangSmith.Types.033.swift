public import Coder
import Coder_Macros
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
    public struct BulkExportDestination: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.BulkExportDestination.DestinationType.s3)
        public let destinationType: LangSmith.BulkExportDestination.DestinationType
        public var displayName: String
        public var config: LangSmith.BulkExportDestinationS3Config
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var credentialsKeys: [String]

        public init(
            displayName: String,
            config: LangSmith.BulkExportDestinationS3Config,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialsKeys: [String]
        ) {
            self.displayName = displayName
            self.config = config
            self.id = id
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.credentialsKeys = credentialsKeys
            self.destinationType = .s3
        }

        private init(
            destinationType: LangSmith.BulkExportDestination.DestinationType,
            displayName: String,
            config: LangSmith.BulkExportDestinationS3Config,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialsKeys: [String]
        ) {
            self.destinationType = destinationType
            self.displayName = displayName
            self.config = config
            self.id = id
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.credentialsKeys = credentialsKeys
        }
    }
}

extension LangSmith.BulkExportDestination.DestinationType {
    public var description: String { rawValue }
}

extension LangSmith.BulkExportDestination {
    public enum DestinationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
