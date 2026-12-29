public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            func evaluate(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Runs.Experiments.Request.Evaluate) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Runs.Experiments: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Experiments.Evaluate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evaluate"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Experiments.Request.Evaluate.self)
    }
}

extension LangSmithContracts2.V1.Runs.Experiments {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evaluate: Hashable, Sendable, JSON.Coded {
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.ruleId = ruleId
        }
    }
}
