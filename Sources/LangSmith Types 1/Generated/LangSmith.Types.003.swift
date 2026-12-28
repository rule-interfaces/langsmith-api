public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteClusteringJobConfigResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var message: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, message: String) {
            self.id = id
            self.message = message
        }
    }
}
