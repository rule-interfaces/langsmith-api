public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationQueueRubricItem: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var description: String?
        public var valueDescriptions: [String: String]?
        public var scoreDescriptions: [String: String]?
        public var isRequired: Bool?
        public var requiredIf: LangSmith.RubricItemConditions?
        public var visibleIf: LangSmith.RubricItemConditions?
        public var isAssertion: Bool?
        public var regexValidator: String?
        public var feedbackConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feedbackConfig: LangSmith.FeedbackConfigSchema?

        public init(
            feedbackKey: String,
            description: String? = nil,
            valueDescriptions: [String: String]? = nil,
            scoreDescriptions: [String: String]? = nil,
            isRequired: Bool? = nil,
            requiredIf: LangSmith.RubricItemConditions? = nil,
            visibleIf: LangSmith.RubricItemConditions? = nil,
            isAssertion: Bool? = nil,
            regexValidator: String? = nil,
            feedbackConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feedbackConfig: LangSmith.FeedbackConfigSchema? = nil
        ) {
            self.feedbackKey = feedbackKey
            self.description = description
            self.valueDescriptions = valueDescriptions
            self.scoreDescriptions = scoreDescriptions
            self.isRequired = isRequired
            self.requiredIf = requiredIf
            self.visibleIf = visibleIf
            self.isAssertion = isAssertion
            self.regexValidator = regexValidator
            self.feedbackConfigId = feedbackConfigId
            self.feedbackConfig = feedbackConfig
        }
    }
}
