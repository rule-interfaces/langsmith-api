public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Evaluators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spend: Spend.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts4.V1.Platform.Evaluators.Spend.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.EvaluatorsGetEvaluatorSpendResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Spend: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Evaluators.Spend.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/evaluators/spend"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Evaluators.Spend.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Evaluators.Spend {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Evaluators.Spend.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var periodStart: String
        public var groupBy: String?
        public var evaluatorId: String?
        public var sessionId: String?
        public var datasetId: String?
        public var resourceId: LangSmith.Joined<String>?
        public var type: String?
        public var feedbackKey: String?
        public var tagValueId: LangSmith.Joined<String>?
        public var agentId: String?

        public init(
            periodStart: String,
            groupBy: String? = nil,
            evaluatorId: String? = nil,
            sessionId: String? = nil,
            datasetId: String? = nil,
            resourceId: LangSmith.Joined<String>? = nil,
            type: String? = nil,
            feedbackKey: String? = nil,
            tagValueId: LangSmith.Joined<String>? = nil,
            agentId: String? = nil
        ) {
            self.periodStart = periodStart
            self.groupBy = groupBy
            self.evaluatorId = evaluatorId
            self.sessionId = sessionId
            self.datasetId = datasetId
            self.resourceId = resourceId
            self.type = type
            self.feedbackKey = feedbackKey
            self.tagValueId = tagValueId
            self.agentId = agentId
        }
    }
}
