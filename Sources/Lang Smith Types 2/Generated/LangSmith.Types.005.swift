public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStatsGroupBy: Hashable, Sendable, JSON.Coded {
        public var attribute: LangSmith.RunStatsGroupBy.Attribute
        public var path: String?
        public var maxGroups: Int64?

        public init(attribute: LangSmith.RunStatsGroupBy.Attribute, path: String? = nil, maxGroups: Int64? = nil) {
            self.attribute = attribute
            self.path = path
            self.maxGroups = maxGroups
        }
    }
}

extension LangSmith.RunStatsGroupBy.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "run_type": .runType
            case "tag": .tag
            case "metadata": .metadata
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .runType: "run_type"
        case .tag: "tag"
        case .metadata: "metadata"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunStatsGroupBy {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case runType
        case tag
        case metadata
        case other(String)
    }
}
