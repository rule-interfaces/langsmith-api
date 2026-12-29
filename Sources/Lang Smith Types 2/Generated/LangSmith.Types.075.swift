public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsCreateCodeEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public var advancedFeaturesEnabled: Bool?
        public var code: String?
        public var codeEvaluatorInput: LangSmith.EvaluatorsCreateCodeEvaluatorRequest.CodeEvaluatorInput?
        public var dependencies: String?
        public var language: String?
        public var managedCodeEvaluatorKey: String?
        public var managedCodeEvaluatorSettings: [String: LangSmith.EvaluatorsManagedCodeEvaluatorMetricSetting]?
        public var requireAttachments: Bool?
        public var workspaceSecretsKeys: [String]?

        public init(
            advancedFeaturesEnabled: Bool? = nil,
            code: String? = nil,
            codeEvaluatorInput: LangSmith.EvaluatorsCreateCodeEvaluatorRequest.CodeEvaluatorInput? = nil,
            dependencies: String? = nil,
            language: String? = nil,
            managedCodeEvaluatorKey: String? = nil,
            managedCodeEvaluatorSettings: [String: LangSmith.EvaluatorsManagedCodeEvaluatorMetricSetting]? = nil,
            requireAttachments: Bool? = nil,
            workspaceSecretsKeys: [String]? = nil
        ) {
            self.advancedFeaturesEnabled = advancedFeaturesEnabled
            self.code = code
            self.codeEvaluatorInput = codeEvaluatorInput
            self.dependencies = dependencies
            self.language = language
            self.managedCodeEvaluatorKey = managedCodeEvaluatorKey
            self.managedCodeEvaluatorSettings = managedCodeEvaluatorSettings
            self.requireAttachments = requireAttachments
            self.workspaceSecretsKeys = workspaceSecretsKeys
        }
    }
}

extension LangSmith.EvaluatorsCreateCodeEvaluatorRequest.CodeEvaluatorInput {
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

extension LangSmith.EvaluatorsCreateCodeEvaluatorRequest {
    public enum CodeEvaluatorInput: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thread
        case allMessages
        case humanAiPairs
        case firstHumanLastAi
        case trajectory
        case other(String)
    }
}
