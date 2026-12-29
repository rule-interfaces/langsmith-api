public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesCodeEvaluator: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var requireAttachments: Bool
        public var advancedFeaturesEnabled: Bool?
        public var codeEvaluatorInput: LangSmith.RulesCodeEvaluator.CodeEvaluatorInput?
        public var language: LangSmith.RulesCodeEvaluator.Language?

        public init(
            code: String,
            requireAttachments: Bool,
            advancedFeaturesEnabled: Bool? = nil,
            codeEvaluatorInput: LangSmith.RulesCodeEvaluator.CodeEvaluatorInput? = nil,
            language: LangSmith.RulesCodeEvaluator.Language? = nil
        ) {
            self.code = code
            self.requireAttachments = requireAttachments
            self.advancedFeaturesEnabled = advancedFeaturesEnabled
            self.codeEvaluatorInput = codeEvaluatorInput
            self.language = language
        }
    }
}

extension LangSmith.RulesCodeEvaluator.CodeEvaluatorInput {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THREAD": .thread
            case "ALL_MESSAGES": .allMessages
            case "HUMAN_AI_PAIRS": .humanAiPairs
            case "FIRST_HUMAN_LAST_AI": .firstHumanLastAi
            case "TRAJECTORY": .trajectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thread: "THREAD"
        case .allMessages: "ALL_MESSAGES"
        case .humanAiPairs: "HUMAN_AI_PAIRS"
        case .firstHumanLastAi: "FIRST_HUMAN_LAST_AI"
        case .trajectory: "TRAJECTORY"
        case .other(let value): value
        }
    }
}

extension LangSmith.RulesCodeEvaluator.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PYTHON": .python
            case "JAVASCRIPT": .javascript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .python: "PYTHON"
        case .javascript: "JAVASCRIPT"
        case .other(let value): value
        }
    }
}

extension LangSmith.RulesCodeEvaluator {
    public enum CodeEvaluatorInput: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thread
        case allMessages
        case humanAiPairs
        case firstHumanLastAi
        case trajectory
        case other(String)
    }
}

extension LangSmith.RulesCodeEvaluator {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case javascript
        case other(String)
    }
}
