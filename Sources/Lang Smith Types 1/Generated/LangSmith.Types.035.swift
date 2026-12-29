public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeEvaluatorTopLevel: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var language: LangSmith.CodeEvaluatorTopLevel.Language?
        public var requireAttachments: Bool?
        public var codeEvaluatorInput: LangSmith.CodeEvaluatorTopLevel.CodeEvaluatorInput?
        public var advancedFeaturesEnabled: Bool?

        public init(
            code: String,
            language: LangSmith.CodeEvaluatorTopLevel.Language? = nil,
            requireAttachments: Bool? = nil,
            codeEvaluatorInput: LangSmith.CodeEvaluatorTopLevel.CodeEvaluatorInput? = nil,
            advancedFeaturesEnabled: Bool? = nil
        ) {
            self.code = code
            self.language = language
            self.requireAttachments = requireAttachments
            self.codeEvaluatorInput = codeEvaluatorInput
            self.advancedFeaturesEnabled = advancedFeaturesEnabled
        }
    }
}

extension LangSmith.CodeEvaluatorTopLevel.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "python": .python
            case "javascript": .javascript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .python: "python"
        case .javascript: "javascript"
        case .other(let value): value
        }
    }
}

extension LangSmith.CodeEvaluatorTopLevel.CodeEvaluatorInput {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thread": .thread
            case "all_messages": .allMessages
            case "human_ai_pairs": .humanAiPairs
            case "first_human_last_ai": .firstHumanLastAi
            case "trajectory": .trajectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thread: "thread"
        case .allMessages: "all_messages"
        case .humanAiPairs: "human_ai_pairs"
        case .firstHumanLastAi: "first_human_last_ai"
        case .trajectory: "trajectory"
        case .other(let value): value
        }
    }
}

extension LangSmith.CodeEvaluatorTopLevel {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case javascript
        case other(String)
    }
}

extension LangSmith.CodeEvaluatorTopLevel {
    public enum CodeEvaluatorInput: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thread
        case allMessages
        case humanAiPairs
        case firstHumanLastAi
        case trajectory
        case other(String)
    }
}
