public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedRun: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var rank: Int64
        public var highlightReason: String
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clusterName: String?
        public var summary: String?

        public init(
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            rank: Int64,
            highlightReason: String,
            clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clusterName: String? = nil,
            summary: String? = nil
        ) {
            self.runId = runId
            self.rank = rank
            self.highlightReason = highlightReason
            self.clusterId = clusterId
            self.clusterName = clusterName
            self.summary = summary
        }
    }
}
