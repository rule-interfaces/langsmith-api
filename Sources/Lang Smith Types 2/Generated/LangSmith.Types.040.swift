public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackConfig: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.FeedbackConfig.TypeValue
        public var min: Double?
        public var max: Double?
        public var categories: [LangSmith.FeedbackCategory]?
        public var allowsMultipleCategories: Bool?

        public init(type: LangSmith.FeedbackConfig.TypeValue, min: Double? = nil, max: Double? = nil, categories: [LangSmith.FeedbackCategory]? = nil, allowsMultipleCategories: Bool? = nil) {
            self.type = type
            self.min = min
            self.max = max
            self.categories = categories
            self.allowsMultipleCategories = allowsMultipleCategories
        }
    }
}

extension LangSmith.FeedbackConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continuous": .continuous
            case "categorical": .categorical
            case "freeform": .freeform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continuous: "continuous"
        case .categorical: "categorical"
        case .freeform: "freeform"
        case .other(let value): value
        }
    }
}

extension LangSmith.FeedbackConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continuous
        case categorical
        case freeform
        case other(String)
    }
}
