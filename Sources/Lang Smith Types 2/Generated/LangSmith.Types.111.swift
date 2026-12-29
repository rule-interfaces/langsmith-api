public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadshareThreadManifest: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionName: String
        public var threadId: String

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sessionName: String, threadId: String) {
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.threadId = threadId
        }
    }
}
