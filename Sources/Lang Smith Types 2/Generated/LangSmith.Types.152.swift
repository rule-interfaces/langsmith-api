public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleLogActionResponse: Hashable, Sendable, JSON.Coded {
        public var outcome: LangSmith.RuleLogActionResponse.Outcome
        public var payload: JSON?

        public init(outcome: LangSmith.RuleLogActionResponse.Outcome, payload: JSON? = nil) {
            self.outcome = outcome
            self.payload = payload
        }
    }
}

extension LangSmith.RuleLogActionResponse.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "skipped": .skipped
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .skipped: "skipped"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension LangSmith.RuleLogActionResponse {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case skipped
        case error
        case other(String)
    }
}
