public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleCustomChartSubSectionResponse: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var index: Int64
        public var id: LangSmith.SingleCustomChartSubSectionResponse.Id
        public var charts: [LangSmith.SingleCustomChartResponse]
        public var description: String?

        public init(title: String, index: Int64, id: LangSmith.SingleCustomChartSubSectionResponse.Id, charts: [LangSmith.SingleCustomChartResponse], description: String? = nil) {
            self.title = title
            self.index = index
            self.id = id
            self.charts = charts
            self.description = description
        }
    }
}

extension LangSmith.SingleCustomChartSubSectionResponse.Id {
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

extension LangSmith.SingleCustomChartSubSectionResponse {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        indirect case text(String)
        case other(JSON)
    }
}
