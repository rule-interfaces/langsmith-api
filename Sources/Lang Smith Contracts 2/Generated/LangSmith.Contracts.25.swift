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
    public struct TrajectoryModels: TrajectoryModels.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Request.Create) async throws(LangSmith.Failure) -> LangSmith.RunRules
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.TrajectoryModels: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/rules/trajectory-models"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.TrajectoryModels {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var questions: [String: LangSmith.DecisionModelQuestion]
        public var samplingRate: Double?
        public var filter: String?

        public init(displayName: String, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, questions: [String: LangSmith.DecisionModelQuestion], samplingRate: Double? = nil, filter: String? = nil) {
            self.displayName = displayName
            self.sessionId = sessionId
            self.questions = questions
            self.samplingRate = samplingRate
            self.filter = filter
        }
    }
}
