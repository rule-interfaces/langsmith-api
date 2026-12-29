public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Public.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Runs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.QueryRunResponse
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Runs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Public.Threads.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var selects: [String]

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, selects: [String]) {
            self.startTime = startTime
            self.selects = selects
        }
    }
}
