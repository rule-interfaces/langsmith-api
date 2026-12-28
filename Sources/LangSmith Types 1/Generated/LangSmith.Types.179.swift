public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRunEvent: Hashable, Sendable, JSON.Coded {
        public var kwargs: JSON?
        public var name: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(kwargs: JSON? = nil, name: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.kwargs = kwargs
            self.name = name
            self.time = time
        }
    }
}
