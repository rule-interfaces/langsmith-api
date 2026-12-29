public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.V2.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func get(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts.API.V2.Runs.Url.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.QueryRunURLResponse
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Url: HTTP.Interface {}

extension LangSmithContracts.API.V2.Runs.Url.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "url"
        HTTP.Query.form(LangSmithContracts.API.V2.Runs.Url.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Runs.Url {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Runs.Url.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String
        public var traceId: String
        public var startTime: String?

        public init(projectId: String, traceId: String, startTime: String? = nil) {
            self.projectId = projectId
            self.traceId = traceId
            self.startTime = startTime
        }
    }
}
