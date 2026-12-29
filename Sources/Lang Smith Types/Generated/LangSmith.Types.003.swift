public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartsSection: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var id: LangSmith.CustomChartsSection.Id
        public var charts: [LangSmith.CustomChartsSection.Charts]
        public var description: String?
        public var index: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdBy: String?
        public var subSections: [LangSmith.SingleCustomChartSubSectionResponse]?
        public var layout: LangSmith.DashboardLayoutOutput?

        public init(
            title: String,
            id: LangSmith.CustomChartsSection.Id,
            charts: [LangSmith.CustomChartsSection.Charts],
            description: String? = nil,
            index: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdBy: String? = nil,
            subSections: [LangSmith.SingleCustomChartSubSectionResponse]? = nil,
            layout: LangSmith.DashboardLayoutOutput? = nil
        ) {
            self.title = title
            self.id = id
            self.charts = charts
            self.description = description
            self.index = index
            self.sessionId = sessionId
            self.createdBy = createdBy
            self.subSections = subSections
            self.layout = layout
        }
    }
}

extension LangSmith.CustomChartsSection.Id {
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

extension LangSmith.CustomChartsSection.Charts {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["chart_type"] == .string("text") { return .customTextBlock(try LangSmith.CustomTextBlock.coder.parse(json: json)) }
                if json.isObject
                    && (json["chart_type"] == .string("bar")
                        || json["chart_type"] == .string("kpi")
                        || json["chart_type"] == .string("line")
                        || json["chart_type"] == .string("pie")
                        || json["chart_type"] == .string("table")
                        || json["chart_type"] == .string("top-k"))
                {
                    return .singleCustomChartResponse(try LangSmith.SingleCustomChartResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .singleCustomChartResponse(let value): try LangSmith.SingleCustomChartResponse.coder.json(value)
                case .customTextBlock(let value): try LangSmith.CustomTextBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartsSection {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmith.CustomChartsSection {
    public enum Charts: Hashable, Sendable, JSON.Coded {
        indirect case singleCustomChartResponse(LangSmith.SingleCustomChartResponse)
        indirect case customTextBlock(LangSmith.CustomTextBlock)
        case other(JSON)
    }
}
