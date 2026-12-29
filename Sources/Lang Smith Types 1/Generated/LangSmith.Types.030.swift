public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetVersion: Hashable, Sendable, JSON.Coded {
        public var asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tags: [String]?

        public init(asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, tags: [String]? = nil) {
            self.asOf = asOf
            self.tags = tags
        }
    }
}
