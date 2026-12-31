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
    public struct PublicComparativeExperiment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var experimentsInfo: [LangSmith.SimpleExperimentInfo]
        public var name: String?
        public var description: String?
        public var extra: JSON?
        public var feedbackStats: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            experimentsInfo: [LangSmith.SimpleExperimentInfo],
            name: String? = nil,
            description: String? = nil,
            extra: JSON? = nil,
            feedbackStats: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.experimentsInfo = experimentsInfo
            self.name = name
            self.description = description
            self.extra = extra
            self.feedbackStats = feedbackStats
        }
    }
}
