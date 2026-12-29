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
    public struct TenantShareThreadToken: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.TenantShareThreadToken.TypeValue
        public var shareToken: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var threadId: String
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionName: String?

        public init(shareToken: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, threadId: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sessionName: String? = nil) {
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.threadId = threadId
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.type = .thread
        }

        private init(
            type: LangSmith.TenantShareThreadToken.TypeValue,
            shareToken: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            threadId: String,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sessionName: String?
        ) {
            self.type = type
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.threadId = threadId
            self.sessionId = sessionId
            self.sessionName = sessionName
        }
    }
}

extension LangSmith.TenantShareThreadToken.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.TenantShareThreadToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thread
    }
}
