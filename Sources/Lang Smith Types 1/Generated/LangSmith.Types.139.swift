public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemReviewer: Hashable, Sendable, JSON.Coded {
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var identityId: String?
        public var lsUserId: String?
        public var name: String?

        public init(completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, email: String? = nil, identityId: String? = nil, lsUserId: String? = nil, name: String? = nil) {
            self.completedAt = completedAt
            self.email = email
            self.identityId = identityId
            self.lsUserId = lsUserId
            self.name = name
        }
    }
}
