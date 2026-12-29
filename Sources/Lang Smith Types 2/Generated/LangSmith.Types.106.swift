public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUser: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(email: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.name = name
        }
    }
}
