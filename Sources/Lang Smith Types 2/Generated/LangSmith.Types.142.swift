public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantShareDatasetToken: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.TenantShareDatasetToken.TypeValue
        public var shareToken: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var datasetName: String?

        public init(shareToken: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, datasetName: String? = nil) {
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.type = .dataset
        }

        private init(
            type: LangSmith.TenantShareDatasetToken.TypeValue,
            shareToken: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            datasetName: String?
        ) {
            self.type = type
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.datasetName = datasetName
        }
    }
}

extension LangSmith.TenantShareDatasetToken.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.TenantShareDatasetToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}
