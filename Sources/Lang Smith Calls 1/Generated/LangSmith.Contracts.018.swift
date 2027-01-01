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

extension LangSmithContracts.API.V2.Public.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func getStream(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.StreamEvent, LangSmith.Failure>
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQuerySingleThreadStatsResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Stats: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stats"
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Stats.GetStream: HTTP.Streaming {
    public typealias Part = LangSmith.StreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stats"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Stats.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text) }
}

extension LangSmithContracts.API.V2.Public.Threads.Stats {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Public.Threads.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var selects: [String]

        public init(selects: [String]) {
            self.selects = selects
        }
    }
}
