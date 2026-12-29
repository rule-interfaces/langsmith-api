public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsEvaluator: Hashable, Sendable, JSON.Coded {
        public var codeEvaluator: LangSmith.EvaluatorsCodeEvaluator?
        public var createdAt: String?
        public var createdBy: String?
        public var feedbackKeys: [String]?
        public var id: String?
        public var isManaged: Bool?
        public var llmEvaluator: LangSmith.EvaluatorsLLMEvaluator?
        public var metadata: JSON?
        public var name: String?
        public var runRules: [LangSmith.EvaluatorsEvaluatorRunRule]?
        public var tenantId: String?
        public var type: LangSmith.EvaluatorsEvaluator.TypeValue?
        public var updatedAt: String?

        public init(
            codeEvaluator: LangSmith.EvaluatorsCodeEvaluator? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            feedbackKeys: [String]? = nil,
            id: String? = nil,
            isManaged: Bool? = nil,
            llmEvaluator: LangSmith.EvaluatorsLLMEvaluator? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            runRules: [LangSmith.EvaluatorsEvaluatorRunRule]? = nil,
            tenantId: String? = nil,
            type: LangSmith.EvaluatorsEvaluator.TypeValue? = nil,
            updatedAt: String? = nil
        ) {
            self.codeEvaluator = codeEvaluator
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.feedbackKeys = feedbackKeys
            self.id = id
            self.isManaged = isManaged
            self.llmEvaluator = llmEvaluator
            self.metadata = metadata
            self.name = name
            self.runRules = runRules
            self.tenantId = tenantId
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.EvaluatorsEvaluator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "llm": .llm
            case "code": .code
            case "decision_model": .decisionModel
            case "trajectory": .trajectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .llm: "llm"
        case .code: "code"
        case .decisionModel: "decision_model"
        case .trajectory: "trajectory"
        case .other(let value): value
        }
    }
}

extension LangSmith.EvaluatorsEvaluator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case llm
        case code
        case decisionModel
        case trajectory
        case other(String)
    }
}
