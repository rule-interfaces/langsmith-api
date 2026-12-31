public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelQuestion: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.DecisionModelQuestion.TypeValue
        public var instructions: String
        public var yes: String?
        public var no: String?
        public var options: LangSmith.DecisionModelQuestion.Options?
        public var levels: [String]?

        public init(
            type: LangSmith.DecisionModelQuestion.TypeValue,
            instructions: String,
            yes: String? = nil,
            no: String? = nil,
            options: LangSmith.DecisionModelQuestion.Options? = nil,
            levels: [String]? = nil
        ) {
            self.type = type
            self.instructions = instructions
            self.yes = yes
            self.no = no
            self.options = options
            self.levels = levels
        }
    }
}

extension LangSmith.DecisionModelQuestion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noul": .noul
            case "choice": .choice
            case "score": .score
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noul: "noul"
        case .choice: "choice"
        case .score: "score"
        case .other(let value): value
        }
    }
}

extension LangSmith.DecisionModelQuestion.Options {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Optional(String.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Optional(String.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.DecisionModelQuestion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noul
        case choice
        case score
        case other(String)
    }
}

extension LangSmith.DecisionModelQuestion {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: String?])
        case other(JSON)
    }
}
