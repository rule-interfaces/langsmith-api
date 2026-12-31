public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackSource: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var metadata: JSON?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userName: String?

        public init(
            type: String? = nil,
            metadata: JSON? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userName: String? = nil
        ) {
            self.type = type
            self.metadata = metadata
            self.userId = userId
            self.lsUserId = lsUserId
            self.userName = userName
        }
    }
}
