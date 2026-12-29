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

extension LangSmithContracts2.V1.Runs.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trigger: Trigger.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.Runs.Rules.Trigger.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Trigger: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.Trigger.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/rules/trigger"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Rules.Trigger.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Trigger {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Runs.Rules.Trigger.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.ruleIds = ruleIds
            self.datasetId = datasetId
        }
    }
}
