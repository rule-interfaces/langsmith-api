public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Charts: Charts.Interface, Sendable {
        public protocol Interface {
            var section: LangSmithContracts3.V1.Charts.Section { get }
            var preview: LangSmithContracts3.V1.Charts.Preview { get }
            var create: LangSmithContracts3.V1.Charts.Create { get }
            func createCharts(_ request: LangSmithContracts3.V1.Charts.Request.CreateCharts) async throws(LangSmith.Failure) -> LangSmith.CustomChartsResponse
            func get(
                chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.Charts.Request.GetQuery,
                _ request: LangSmithContracts3.V1.Charts.Request.Get
            ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Get
            func update(
                chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.Charts.Request.UpdateQuery,
                _ request: LangSmithContracts3.V1.Charts.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Update
            func delete(chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts3.V1.Charts.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Charts: HTTP.Interface {}

extension LangSmithContracts3.V1.Charts.CreateCharts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/charts"
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Request.CreateCharts.self)
    }
}

extension LangSmithContracts3.V1.Charts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/charts/create", "api/v1/charts/preview", "api/v1/charts/section")
        "api/v1/charts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Request.GetQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Request.Get.self)
    }
}

extension LangSmithContracts3.V1.Charts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/charts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Request.UpdateQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Charts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/charts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts3.V1.Charts {
    public enum Request {}
}

extension LangSmithContracts3.V1.Charts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCharts: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stride: LangSmith.TimedeltaInput?
        public var omitData: Bool?
        public var afterIndex: Int64?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            timezone: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stride: LangSmith.TimedeltaInput? = nil,
            omitData: Bool? = nil,
            afterIndex: Int64? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.timezone = timezone
            self.startTime = startTime
            self.endTime = endTime
            self.stride = stride
            self.omitData = omitData
            self.afterIndex = afterIndex
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Request.GetQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Request.GetQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stride: LangSmith.TimedeltaInput?
        public var omitData: Bool?
        public var afterIndex: Int64?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            timezone: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stride: LangSmith.TimedeltaInput? = nil,
            omitData: Bool? = nil,
            afterIndex: Int64? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.timezone = timezone
            self.startTime = startTime
            self.endTime = endTime
            self.stride = stride
            self.omitData = omitData
            self.afterIndex = afterIndex
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Request.UpdateQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Request.UpdateQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var index: Int64?
        public var chartType: LangSmithContracts3.V1.Charts.Request.Update.ChartType?
        public var series: [LangSmith.CustomChartSeriesUpdate]?
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var commonFilters: LangSmith.CustomChartSeriesFilters?
        public var markdown: String?

        public init(
            title: String? = nil,
            description: String? = nil,
            index: Int64? = nil,
            chartType: LangSmithContracts3.V1.Charts.Request.Update.ChartType? = nil,
            series: [LangSmith.CustomChartSeriesUpdate]? = nil,
            sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            commonFilters: LangSmith.CustomChartSeriesFilters? = nil,
            markdown: String? = nil
        ) {
            self.title = title
            self.description = description
            self.index = index
            self.chartType = chartType
            self.series = series
            self.sectionId = sectionId
            self.metadata = metadata
            self.commonFilters = commonFilters
            self.markdown = markdown
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Request.DeleteQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Request.DeleteQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts {
    public enum Reply {}
}

extension LangSmithContracts3.V1.Charts.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case singleCustomChartResponse(LangSmith.SingleCustomChartResponse)
        indirect case customTextBlockResponse(LangSmith.CustomTextBlockResponse)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Charts.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case customChartResponse(LangSmith.CustomChartResponse)
        indirect case customTextBlockResponse(LangSmith.CustomTextBlockResponse)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Charts.Request.GetQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Request.GetQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Reply.Get {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["chart_type"] == .string("text") { return .customTextBlockResponse(try LangSmith.CustomTextBlockResponse.coder.parse(json: json)) }
                if json.isObject
                    && (json["chart_type"] == .string("line")
                        || json["chart_type"] == .string("bar")
                        || json["chart_type"] == .string("table")
                        || json["chart_type"] == .string("kpi")
                        || json["chart_type"] == .string("top-k")
                        || json["chart_type"] == .string("pie"))
                {
                    return .singleCustomChartResponse(try LangSmith.SingleCustomChartResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .singleCustomChartResponse(let value): try LangSmith.SingleCustomChartResponse.coder.json(value)
                case .customTextBlockResponse(let value): try LangSmith.CustomTextBlockResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.Charts.Request.UpdateQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Request.UpdateQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Request.Update.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "line": .line
            case "bar": .bar
            case "table": .table
            case "kpi": .kpi
            case "top-k": .topK
            case "pie": .pie
            case "text": .text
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
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Charts.Request.Update {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case line
        case bar
        case table
        case kpi
        case topK
        case pie
        case text
        case other(String)
    }
}

extension LangSmithContracts3.V1.Charts.Reply.Update {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["chart_type"] == .string("text") { return .customTextBlockResponse(try LangSmith.CustomTextBlockResponse.coder.parse(json: json)) }
                if json.isObject
                    && (json["chart_type"] == .string("line")
                        || json["chart_type"] == .string("bar")
                        || json["chart_type"] == .string("table")
                        || json["chart_type"] == .string("kpi")
                        || json["chart_type"] == .string("top-k")
                        || json["chart_type"] == .string("pie"))
                {
                    return .customChartResponse(try LangSmith.CustomChartResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartResponse(let value): try LangSmith.CustomChartResponse.coder.json(value)
                case .customTextBlockResponse(let value): try LangSmith.CustomTextBlockResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.Charts.Request.DeleteQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Request.DeleteQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}
