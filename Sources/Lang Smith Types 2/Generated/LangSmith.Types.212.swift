public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStatsGroupBySeriesResponse: Hashable, Sendable, JSON.Coded {
        public var attribute: LangSmith.RunStatsGroupBySeriesResponse.Attribute
        public var path: String?
        public var maxGroups: Int64?
        public var setBy: LangSmith.RunStatsGroupBySeriesResponse.SetBy?

        public init(attribute: LangSmith.RunStatsGroupBySeriesResponse.Attribute, path: String? = nil, maxGroups: Int64? = nil, setBy: LangSmith.RunStatsGroupBySeriesResponse.SetBy? = nil) {
            self.attribute = attribute
            self.path = path
            self.maxGroups = maxGroups
            self.setBy = setBy
        }
    }
}

extension LangSmith.RunStatsGroupBySeriesResponse.Attribute {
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

extension LangSmith.RunStatsGroupBySeriesResponse.SetBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "section": .section
            case "series": .series
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .section: "section"
        case .series: "series"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunStatsGroupBySeriesResponse {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case runType
        case tag
        case metadata
        case other(String)
    }
}

extension LangSmith.RunStatsGroupBySeriesResponse {
    public enum SetBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case section
        case series
        case other(String)
    }
}
