public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleCustomChartResponse: Hashable, Sendable, JSON.Coded {
        public var data: [LangSmith.CustomChartsDataPoint]
        public var id: LangSmith.SingleCustomChartResponse.Id
        public var title: String
        public var index: Int64
        public var chartType: LangSmith.SingleCustomChartResponse.ChartType
        public var series: [LangSmith.CustomChartSeriesOutput]
        public var description: String?
        public var metadata: JSON?
        public var commonFilters: LangSmith.CustomChartSeriesFilters?

        public init(
            data: [LangSmith.CustomChartsDataPoint],
            id: LangSmith.SingleCustomChartResponse.Id,
            title: String,
            index: Int64,
            chartType: LangSmith.SingleCustomChartResponse.ChartType,
            series: [LangSmith.CustomChartSeriesOutput],
            description: String? = nil,
            metadata: JSON? = nil,
            commonFilters: LangSmith.CustomChartSeriesFilters? = nil
        ) {
            self.data = data
            self.id = id
            self.title = title
            self.index = index
            self.chartType = chartType
            self.series = series
            self.description = description
            self.metadata = metadata
            self.commonFilters = commonFilters
        }
    }
}

extension LangSmith.SingleCustomChartResponse.Id {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .uuid(try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuid(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.SingleCustomChartResponse.ChartType {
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

extension LangSmith.SingleCustomChartResponse {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmith.SingleCustomChartResponse {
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
