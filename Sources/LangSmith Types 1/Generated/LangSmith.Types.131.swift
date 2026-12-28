public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartGroupByPlain: Hashable, Sendable, JSON.Coded {
        public var attribute: LangSmith.CustomChartGroupByPlain.Attribute

        public init(attribute: LangSmith.CustomChartGroupByPlain.Attribute) {
            self.attribute = attribute
        }
    }
}

extension LangSmith.CustomChartGroupByPlain.Attribute {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("name")].contains(json) { return .name(try String.coder.parse(json: json)) }
                if json.isString && [.string("run_type")].contains(json) { return .runType(try String.coder.parse(json: json)) }
                if json.isString && [.string("tag")].contains(json) { return .tag(try String.coder.parse(json: json)) }
                if json.isString && [.string("project")].contains(json) { return .project(try String.coder.parse(json: json)) }
                if json.isString && [.string("status")].contains(json) { return .status(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .name(let value): try String.coder.json(value)
                case .runType(let value): try String.coder.json(value)
                case .tag(let value): try String.coder.json(value)
                case .project(let value): try String.coder.json(value)
                case .status(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.CustomChartGroupByPlain {
    public enum Attribute: Hashable, Sendable, JSON.Coded {
        indirect case name(String)
        indirect case runType(String)
        indirect case tag(String)
        indirect case project(String)
        indirect case status(String)
        case other(JSON)
    }
}
