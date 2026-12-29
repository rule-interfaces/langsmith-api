public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunShare: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sharedTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sharedTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.runId = runId
            self.sharedTraceId = sharedTraceId
            self.shareToken = shareToken
        }
    }
}
