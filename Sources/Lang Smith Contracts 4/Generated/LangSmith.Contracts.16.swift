public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluators: Evaluators.Interface, Sendable {
        public protocol Interface {
            var spend: LangSmithContracts4.V1.Platform.Evaluators.Spend { get }
            func list(_ query: LangSmithContracts4.V1.Platform.Evaluators.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsListEvaluatorsResponse
            func create(_ request: LangSmithContracts4.V1.Platform.Evaluators.Request.Create) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsCreateEvaluatorResponse
            func delete(_ query: LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteQuery) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsBulkDeleteEvaluatorsResponse
            func get(evaluatorId: String) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsEvaluator
            func update(evaluatorId: String, _ request: LangSmithContracts4.V1.Platform.Evaluators.Request.Update) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsUpdateEvaluatorResponse
            func delete(evaluatorId: String, _ query: LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteEvaluatorIdQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Evaluators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/evaluators"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Evaluators.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/evaluators"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Evaluators.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/evaluators"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteQuery.self).minimum(1, "evaluator_ids") { $0.evaluatorIds.elements.count }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/platform/evaluators/spend")
        "api/v1/platform/evaluators"
        \.evaluatorId
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/evaluators"
        \.evaluatorId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Evaluators.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.DeleteEvaluatorId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/evaluators"
        \.evaluatorId
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Evaluators.Request.DeleteEvaluatorIdQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var nameContains: String?
        public var tagValueId: LangSmith.Joined<String>?
        public var feedbackKey: String?
        public var resourceId: LangSmith.Joined<String>?
        public var agentId: String?
        public var metadata: String?
        public var sortBy: String?
        public var sortByDesc: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            type: String? = nil,
            nameContains: String? = nil,
            tagValueId: LangSmith.Joined<String>? = nil,
            feedbackKey: String? = nil,
            resourceId: LangSmith.Joined<String>? = nil,
            agentId: String? = nil,
            metadata: String? = nil,
            sortBy: String? = nil,
            sortByDesc: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.type = type
            self.nameContains = nameContains
            self.tagValueId = tagValueId
            self.feedbackKey = feedbackKey
            self.resourceId = resourceId
            self.agentId = agentId
            self.metadata = metadata
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var codeEvaluator: LangSmith.EvaluatorsCreateCodeEvaluatorRequest?
        public var llmEvaluator: LangSmith.EvaluatorsCreateLLMEvaluatorRequest?
        public var metadata: JSON?
        public var name: String?
        public var type: LangSmithContracts4.V1.Platform.Evaluators.Request.Create.TypeValue?

        public init(
            codeEvaluator: LangSmith.EvaluatorsCreateCodeEvaluatorRequest? = nil,
            llmEvaluator: LangSmith.EvaluatorsCreateLLMEvaluatorRequest? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            type: LangSmithContracts4.V1.Platform.Evaluators.Request.Create.TypeValue? = nil
        ) {
            self.codeEvaluator = codeEvaluator
            self.llmEvaluator = llmEvaluator
            self.metadata = metadata
            self.name = name
            self.type = type
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var evaluatorIds: LangSmith.Joined<String>
        public var deleteRunRules: Bool?

        public init(evaluatorIds: LangSmith.Joined<String>, deleteRunRules: Bool? = nil) {
            self.evaluatorIds = evaluatorIds
            self.deleteRunRules = deleteRunRules
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var codeEvaluator: LangSmith.EvaluatorsUpdateCodeEvaluatorRequest?
        public var llmEvaluator: LangSmith.EvaluatorsUpdateLLMEvaluatorRequest?
        public var metadata: JSON?
        public var name: String?

        public init(
            codeEvaluator: LangSmith.EvaluatorsUpdateCodeEvaluatorRequest? = nil,
            llmEvaluator: LangSmith.EvaluatorsUpdateLLMEvaluatorRequest? = nil,
            metadata: JSON? = nil,
            name: String? = nil
        ) {
            self.codeEvaluator = codeEvaluator
            self.llmEvaluator = llmEvaluator
            self.metadata = metadata
            self.name = name
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteEvaluatorIdQuery: Hashable, Sendable, Form.Coded {
        public var deleteRunRules: Bool?

        public init(deleteRunRules: Bool? = nil) {
            self.deleteRunRules = deleteRunRules
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Request.Create.TypeValue {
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

extension LangSmithContracts4.V1.Platform.Evaluators.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case llm
        case code
        case decisionModel
        case trajectory
        case other(String)
    }
}
