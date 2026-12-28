public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparativeExperimentBase: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String?
        public var description: String?
        public var extra: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String? = nil,
            description: String? = nil,
            extra: JSON? = nil
        ) {
            self.id = id
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.referenceDatasetId = referenceDatasetId
            self.name = name
            self.description = description
            self.extra = extra
        }
    }
}
