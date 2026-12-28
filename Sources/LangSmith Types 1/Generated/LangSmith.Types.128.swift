public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartsDataPoint: Hashable, Sendable, JSON.Coded {
        public var seriesId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var value: LangSmith.CustomChartsDataPoint.Value?
        public var group: String?

        public init(seriesId: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, value: LangSmith.CustomChartsDataPoint.Value? = nil, group: String? = nil) {
            self.seriesId = seriesId
            self.timestamp = timestamp
            self.value = value
            self.group = group
        }
    }
}

extension LangSmith.CustomChartsDataPoint.Value {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartsDataPoint {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case object(JSON)
        case other(JSON)
    }
}
