public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GranularUsageRecord: Hashable, Sendable, JSON.Coded {
        public var dimensions: LangSmith.GranularUsageDimensions
        public var timeBucket: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var traces: Int64?
        public var nodesExecuted: Int64?
        public var agentRuns: Int64?
        public var agentUptimeSeconds: Int64?

        public init(
            dimensions: LangSmith.GranularUsageDimensions,
            timeBucket: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            traces: Int64? = nil,
            nodesExecuted: Int64? = nil,
            agentRuns: Int64? = nil,
            agentUptimeSeconds: Int64? = nil
        ) {
            self.dimensions = dimensions
            self.timeBucket = timeBucket
            self.traces = traces
            self.nodesExecuted = nodesExecuted
            self.agentRuns = agentRuns
            self.agentUptimeSeconds = agentUptimeSeconds
        }
    }
}
