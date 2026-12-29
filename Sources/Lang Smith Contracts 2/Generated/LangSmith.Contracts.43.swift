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

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            var traces: LangSmithContracts2.V1.Runs.Delete.Traces { get }
            func callAsFunction(_ request: LangSmithContracts2.V1.Runs.Delete.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Runs.Delete: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/delete"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Delete.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Runs.Delete {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Runs.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.sessionId = sessionId
            self.traceIds = traceIds
        }
    }
}
