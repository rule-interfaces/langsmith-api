public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartSeriesFilters: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(filter: String? = nil, traceFilter: String? = nil, treeFilter: String? = nil, session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.session = session
        }
    }
}
