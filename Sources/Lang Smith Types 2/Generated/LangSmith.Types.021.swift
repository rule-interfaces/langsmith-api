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
    public struct UserWithPassword: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String
        public var fullName: String?
        public var avatarUrl: String?
        public var password: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String,
            fullName: String? = nil,
            avatarUrl: String? = nil,
            password: String? = nil
        ) {
            self.id = id
            self.lsUserId = lsUserId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.email = email
            self.fullName = fullName
            self.avatarUrl = avatarUrl
            self.password = password
        }
    }
}
