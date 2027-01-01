public import Async_Sequence
public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func stream(
                _ request: LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.SharedSSEEvent, LangSmith.Failure>
            func callAsFunction(_ request: LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadsResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Threads.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/threads/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Query.Stream: HTTP.Streaming {
    public typealias Part = LangSmith.SharedSSEEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/threads/query"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(LangSmithContracts.API.V2.Threads.Query.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text, end: .part("event", ["end"])) }
}

extension LangSmithContracts.API.V2.Threads.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Threads.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aiSearch: String?
        public var cursor: String?
        public var filter: String?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var semFilter: String?
        public var threadFilter: String?
        public var traceFilter: String?
        public var treeFilter: String?

        public init(
            aiSearch: String? = nil,
            cursor: String? = nil,
            filter: String? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            semFilter: String? = nil,
            threadFilter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil
        ) {
            self.aiSearch = aiSearch
            self.cursor = cursor
            self.filter = filter
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.pageSize = pageSize
            self.projectId = projectId
            self.semFilter = semFilter
            self.threadFilter = threadFilter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
        }
    }
}
