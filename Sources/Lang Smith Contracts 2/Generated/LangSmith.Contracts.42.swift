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

extension LangSmithContracts2.V1.Runs.Delete {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Runs.Delete.Traces.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Runs.Delete.Traces: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Delete.Traces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/delete/traces"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Delete.Traces.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Delete.Traces {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Delete.Traces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.sessionId = sessionId
            self.traceIds = traceIds
        }
    }
}
