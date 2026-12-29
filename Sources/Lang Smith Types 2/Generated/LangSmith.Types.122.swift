public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBrowserWindowLinks: Hashable, Sendable, JSON.Coded {
        public var actEmbedUrl: String?
        public var actUrl: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var viewEmbedUrl: String?
        public var viewUrl: String?

        public init(actEmbedUrl: String? = nil, actUrl: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, viewEmbedUrl: String? = nil, viewUrl: String? = nil) {
            self.actEmbedUrl = actEmbedUrl
            self.actUrl = actUrl
            self.expiresAt = expiresAt
            self.viewEmbedUrl = viewEmbedUrl
            self.viewUrl = viewUrl
        }
    }
}
