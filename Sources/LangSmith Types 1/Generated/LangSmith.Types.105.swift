public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryStrideRequestBody: Hashable, Sendable, JSON.Coded {
        public var unit: LangSmith.QueryStrideRequestBody.Unit?
        public var value: Int64?

        public init(unit: LangSmith.QueryStrideRequestBody.Unit? = nil, value: Int64? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}

extension LangSmith.QueryStrideRequestBody.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECOND": .second
            case "MINUTE": .minute
            case "HOUR": .hour
            case "DAY": .day
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "SECOND"
        case .minute: "MINUTE"
        case .hour: "HOUR"
        case .day: "DAY"
        case .other(let value): value
        }
    }
}

extension LangSmith.QueryStrideRequestBody {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case minute
        case hour
        case day
        case other(String)
    }
}
