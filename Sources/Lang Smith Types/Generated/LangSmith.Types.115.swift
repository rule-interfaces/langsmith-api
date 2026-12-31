public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesVolumeResponse: Hashable, Sendable, JSON.Coded {
        public var attachments: [LangSmith.SandboxesVolumeAttachmentResponse]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var description: String?
        public var id: String?
        public var labels: [String: String]?
        public var name: String?
        public var sizeBytes: Int64?
        public var sourceVolumeId: String?
        public var status: String?
        public var statusMessage: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: String?

        public init(
            attachments: [LangSmith.SandboxesVolumeAttachmentResponse]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sizeBytes: Int64? = nil,
            sourceVolumeId: String? = nil,
            status: String? = nil,
            statusMessage: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: String? = nil
        ) {
            self.attachments = attachments
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.labels = labels
            self.name = name
            self.sizeBytes = sizeBytes
            self.sourceVolumeId = sourceVolumeId
            self.status = status
            self.statusMessage = statusMessage
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
