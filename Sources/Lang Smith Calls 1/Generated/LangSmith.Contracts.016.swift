public import Async_Sequence
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Public.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Messages.Request.GetQuery
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.StreamEvent, LangSmith.Failure>
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Messages: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Messages.Get: HTTP.Streaming {
    public typealias Part = LangSmith.StreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "messages"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Messages.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text) }
}

extension LangSmithContracts.API.V2.Public.Threads.Messages {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Public.Threads.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(pageSize: Int64? = nil, cursor: String? = nil, traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.traceId = traceId
        }
    }
}
