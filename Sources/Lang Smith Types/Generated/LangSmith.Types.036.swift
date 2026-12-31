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
    public struct FeedbackConfigSchema: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var feedbackKey: String
        public var feedbackConfig: LangSmith.FeedbackConfig
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isLowerScoreBetter: Bool?
        public var isEnforced: Bool?
        public var isFirst: Bool?
        public var isDeleted: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedbackKey: String,
            feedbackConfig: LangSmith.FeedbackConfig,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isLowerScoreBetter: Bool? = nil,
            isEnforced: Bool? = nil,
            isFirst: Bool? = nil,
            isDeleted: Bool? = nil
        ) {
            self.id = id
            self.feedbackKey = feedbackKey
            self.feedbackConfig = feedbackConfig
            self.tenantId = tenantId
            self.modifiedAt = modifiedAt
            self.isLowerScoreBetter = isLowerScoreBetter
            self.isEnforced = isEnforced
            self.isFirst = isFirst
            self.isDeleted = isDeleted
        }
    }
}
