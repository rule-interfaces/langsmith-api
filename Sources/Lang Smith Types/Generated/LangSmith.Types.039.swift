public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartCreate: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var chartType: LangSmith.CustomChartCreate.ChartType
        public var series: [LangSmith.CustomChartSeriesCreate]
        public var description: String?
        public var index: Int64?
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var commonFilters: LangSmith.CustomChartSeriesFilters?

        public init(
            title: String,
            chartType: LangSmith.CustomChartCreate.ChartType,
            series: [LangSmith.CustomChartSeriesCreate],
            description: String? = nil,
            index: Int64? = nil,
            sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            commonFilters: LangSmith.CustomChartSeriesFilters? = nil
        ) {
            self.title = title
            self.chartType = chartType
            self.series = series
            self.description = description
            self.index = index
            self.sectionId = sectionId
            self.metadata = metadata
            self.commonFilters = commonFilters
        }
    }
}

extension LangSmith.CustomChartCreate.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "line": .line
            case "bar": .bar
            case "table": .table
            case "kpi": .kpi
            case "top-k": .topK
            case "pie": .pie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .line: "line"
        case .bar: "bar"
        case .table: "table"
        case .kpi: "kpi"
        case .topK: "top-k"
        case .pie: "pie"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomChartCreate {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case line
        case bar
        case table
        case kpi
        case topK
        case pie
        case other(String)
    }
}
