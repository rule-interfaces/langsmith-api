public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetShare: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.datasetId = datasetId
            self.shareToken = shareToken
        }
    }
}
