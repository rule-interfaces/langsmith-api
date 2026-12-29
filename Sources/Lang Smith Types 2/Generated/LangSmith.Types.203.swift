public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFMetadata: Hashable, Sendable, JSON.Coded {
        public var uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var product: LangSmith.OCSFProduct

        public init(uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, product: LangSmith.OCSFProduct) {
            self.uid = uid
            self.product = product
        }
    }
}
