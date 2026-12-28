public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct RepoOwner: Hashable, Sendable, JSON.Coded {
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: String?
        public var fullName: String?

        public init(
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            email: String? = nil,
            fullName: String? = nil
        ) {
            self.lsUserId = lsUserId
            self.createdAt = createdAt
            self.identityId = identityId
            self.email = email
            self.fullName = fullName
        }
    }
}
