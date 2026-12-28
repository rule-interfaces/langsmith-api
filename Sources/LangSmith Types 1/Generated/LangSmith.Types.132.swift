public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartGroupByComplex: Hashable, Sendable, JSON.Coded {
        public var attribute: LangSmith.CustomChartGroupByComplex.Attribute
        public var path: String

        public init(attribute: LangSmith.CustomChartGroupByComplex.Attribute, path: String) {
            self.attribute = attribute
            self.path = path
        }
    }
}

extension LangSmith.CustomChartGroupByComplex.Attribute {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("metadata")].contains(json) { return .metadata(try String.coder.parse(json: json)) }
                if json.isString && [.string("feedback_label")].contains(json) { return .feedbackLabel(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metadata(let value): try String.coder.json(value)
                case .feedbackLabel(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartGroupByComplex {
    public enum Attribute: Hashable, Sendable, JSON.Coded {
        indirect case metadata(String)
        indirect case feedbackLabel(String)
        case other(JSON)
    }
}
