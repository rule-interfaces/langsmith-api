public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Runs.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DecisionModels: DecisionModels.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create) async throws(LangSmith.Failure) -> LangSmith.RunRules
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/rules/decision-models"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var prompt: [[JSON]]
        public var questions: [String: LangSmith.DecisionModelQuestion]
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var templateFormat: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.TemplateFormat?
        public var variableMapping: [String: String]?
        public var provider: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.Provider?
        public var model: String?
        public var baseUrl: String?
        public var modelHeaders: [String: String]?
        public var timeoutSeconds: Int64?
        public var maxRetries: Int64?
        public var playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var samplingRate: Double?
        public var filter: String?
        public var groupBy: String?

        public init(
            displayName: String,
            prompt: [[JSON]],
            questions: [String: LangSmith.DecisionModelQuestion],
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            templateFormat: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.TemplateFormat? = nil,
            variableMapping: [String: String]? = nil,
            provider: LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.Provider? = nil,
            model: String? = nil,
            baseUrl: String? = nil,
            modelHeaders: [String: String]? = nil,
            timeoutSeconds: Int64? = nil,
            maxRetries: Int64? = nil,
            playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            samplingRate: Double? = nil,
            filter: String? = nil,
            groupBy: String? = nil
        ) {
            self.displayName = displayName
            self.prompt = prompt
            self.questions = questions
            self.sessionId = sessionId
            self.datasetId = datasetId
            self.templateFormat = templateFormat
            self.variableMapping = variableMapping
            self.provider = provider
            self.model = model
            self.baseUrl = baseUrl
            self.modelHeaders = modelHeaders
            self.timeoutSeconds = timeoutSeconds
            self.maxRetries = maxRetries
            self.playgroundSettingsId = playgroundSettingsId
            self.samplingRate = samplingRate
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.TemplateFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mustache": .mustache
            case "f-string": .fString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mustache: "mustache"
        case .fString: "f-string"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "typesafe": .typesafe
            case "typesafe_compatible": .typesafeCompatible
            case "openai_decisions": .openaiDecisions
            case "azure_openai_decisions": .azureOpenaiDecisions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typesafe: "typesafe"
        case .typesafeCompatible: "typesafe_compatible"
        case .openaiDecisions: "openai_decisions"
        case .azureOpenaiDecisions: "azure_openai_decisions"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create {
    public enum TemplateFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mustache
        case fString
        case other(String)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.DecisionModels.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typesafe
        case typesafeCompatible
        case openaiDecisions
        case azureOpenaiDecisions
        case other(String)
    }
}
