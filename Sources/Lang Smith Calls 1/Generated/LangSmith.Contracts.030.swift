public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Share: Share.Interface, Sendable {
        public protocol Interface {
            func delete(traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts.API.V2.Runs.Share.Request.Delete) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Share: HTTP.Interface {}

extension LangSmithContracts.API.V2.Runs.Share.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "share"
        HTTP.Body.json(LangSmithContracts.API.V2.Runs.Share.Request.Delete.self)
    }
}

extension LangSmithContracts.API.V2.Runs.Share {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Runs.Share.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.sessionId = sessionId
        }
    }
}
