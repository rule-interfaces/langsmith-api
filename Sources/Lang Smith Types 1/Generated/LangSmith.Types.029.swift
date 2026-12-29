public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetDiffInfo: Hashable, Sendable, JSON.Coded {
        public var examplesModified: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var examplesAdded: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var examplesRemoved: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(examplesModified: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], examplesAdded: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], examplesRemoved: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.examplesModified = examplesModified
            self.examplesAdded = examplesAdded
            self.examplesRemoved = examplesRemoved
        }
    }
}
