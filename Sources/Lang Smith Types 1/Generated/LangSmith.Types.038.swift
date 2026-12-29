public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackIngestToken: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var url: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var feedbackKey: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, url: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, feedbackKey: String) {
            self.id = id
            self.url = url
            self.expiresAt = expiresAt
            self.feedbackKey = feedbackKey
        }
    }
}
