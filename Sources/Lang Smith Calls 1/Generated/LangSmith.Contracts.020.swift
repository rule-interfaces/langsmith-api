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

extension LangSmithContracts.API.V2.Public.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            var runs: LangSmithContracts.API.V2.Public.Threads.Traces.Runs { get }
            func list(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Public.Threads.Traces.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ThreadsQueryThreadTracesResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Traces: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Traces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "traces"
        HTTP.Query.form(LangSmithContracts.API.V2.Public.Threads.Traces.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Public.Threads.Traces {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Public.Threads.Traces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var selects: [String]
        public var cursor: String?
        public var pageSize: Int64?
        public var order: String?

        public init(selects: [String], cursor: String? = nil, pageSize: Int64? = nil, order: String? = nil) {
            self.selects = selects
            self.cursor = cursor
            self.pageSize = pageSize
            self.order = order
        }
    }
}
