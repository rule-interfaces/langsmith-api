public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct OCSFUser: Hashable, Sendable, JSON.Coded {
        public var uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var credentialUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, credentialUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.uid = uid
            self.credentialUid = credentialUid
        }
    }
}
