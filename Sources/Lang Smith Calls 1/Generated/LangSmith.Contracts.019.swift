public import Async_Sequence
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Public.Threads.Traces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func getStream(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.StreamEvent, LangSmith.Failure>
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ThreadsPublicSharedThreadTraceRunsResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "traces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Runs.GetStream: HTTP.Streaming {
    public typealias Part = LangSmith.StreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "traces"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text) }
}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Runs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var selects: [String]

        public init(selects: [String]) {
            self.selects = selects
        }
    }
}
