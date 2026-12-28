public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesReviewerProgress: Hashable, Sendable, JSON.Coded {
        public var completedCount: Int64?
        public var email: String?
        public var identityId: String?
        public var isOnRoster: Bool?
        public var lastActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var pendingCount: Int64?

        public init(
            completedCount: Int64? = nil,
            email: String? = nil,
            identityId: String? = nil,
            isOnRoster: Bool? = nil,
            lastActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            pendingCount: Int64? = nil
        ) {
            self.completedCount = completedCount
            self.email = email
            self.identityId = identityId
            self.isOnRoster = isOnRoster
            self.lastActiveAt = lastActiveAt
            self.name = name
            self.pendingCount = pendingCount
        }
    }
}
