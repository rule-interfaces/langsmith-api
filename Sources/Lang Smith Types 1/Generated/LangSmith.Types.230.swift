public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutItem: Hashable, Sendable, JSON.Coded {
        public var chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var widthUnits: Int64

        public init(chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, widthUnits: Int64) {
            self.chartId = chartId
            self.widthUnits = widthUnits
        }
    }
}
