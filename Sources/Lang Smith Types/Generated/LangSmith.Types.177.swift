public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSeriesEvidence: Hashable, Sendable, JSON.Coded {
        public var metricDefinition: LangSmith.RunsanalyticsMetricDefinition
        public var runFilter: String?
        public var windowEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            metricDefinition: LangSmith.RunsanalyticsMetricDefinition,
            runFilter: String? = nil,
            windowEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.metricDefinition = metricDefinition
            self.runFilter = runFilter
            self.windowEnd = windowEnd
            self.windowStart = windowStart
        }
    }
}
