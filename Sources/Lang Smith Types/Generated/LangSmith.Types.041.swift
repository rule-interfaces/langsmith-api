public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var title: String
        public var index: Int64
        public var chartType: LangSmith.CustomChartResponse.ChartType
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?
        public var metadata: JSON?
        public var series: [LangSmith.CustomChartSeriesOutput]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            title: String,
            index: Int64,
            chartType: LangSmith.CustomChartResponse.ChartType,
            sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String? = nil,
            metadata: JSON? = nil,
            series: [LangSmith.CustomChartSeriesOutput]? = nil
        ) {
            self.id = id
            self.title = title
            self.index = index
            self.chartType = chartType
            self.sectionId = sectionId
            self.description = description
            self.metadata = metadata
            self.series = series
        }
    }
}

extension LangSmith.CustomChartResponse.ChartType {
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

extension LangSmith.CustomChartResponse {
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
