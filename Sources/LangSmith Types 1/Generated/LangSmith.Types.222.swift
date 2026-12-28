public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneDNSRecord: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: LangSmith.DataPlanesDataPlaneDNSRecord.TypeValue?
        public var value: String?

        public init(name: String? = nil, type: LangSmith.DataPlanesDataPlaneDNSRecord.TypeValue? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension LangSmith.DataPlanesDataPlaneDNSRecord.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "CNAME": .cname
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .cname: "CNAME"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesDataPlaneDNSRecord {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case other(String)
    }
}
