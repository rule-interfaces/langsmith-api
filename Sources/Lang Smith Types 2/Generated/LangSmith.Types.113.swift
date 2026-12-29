public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareCreateShareTokenResponseBody: Hashable, Sendable, JSON.Coded {
        public var shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.shareToken = shareToken
        }
    }
}
