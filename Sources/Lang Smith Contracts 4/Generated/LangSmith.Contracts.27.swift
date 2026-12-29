public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders, [LangSmith.IssuesIssue]>
            func get(id: String, _ query: LangSmithContracts4.V1.Platform.Issues.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.IssuesIssue
            func views(id: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Issues: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/issues"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders>, HTTP.Reply.JSON<[LangSmith.IssuesIssue].Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders.self), HTTP.Reply.JSON([LangSmith.IssuesIssue].coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/issues"
        \.id
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Issues.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Views: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/issues"
        \.id
        "views"
    }
}

extension LangSmithContracts4.V1.Platform.Issues {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sessionId: String?
        public var sessionName: String?
        public var status: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Status?
        public var severity: Int64?
        public var severityExact: [Int64]?
        public var activity: [LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Activity]?
        public var tag: String?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: String?
        public var sortBy: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.SortBy?
        public var statusFirst: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            sessionId: String? = nil,
            sessionName: String? = nil,
            status: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Status? = nil,
            severity: Int64? = nil,
            severityExact: [Int64]? = nil,
            activity: [LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Activity]? = nil,
            tag: String? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: String? = nil,
            sortBy: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.SortBy? = nil,
            statusFirst: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.status = status
            self.severity = severity
            self.severityExact = severityExact
            self.activity = activity
            self.tag = tag
            self.traceId = traceId
            self.updatedAt = updatedAt
            self.sortBy = sortBy
            self.statusFirst = statusFirst
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeLinearContext: Bool?

        public init(includeLinearContext: Bool? = nil) {
            self.includeLinearContext = includeLinearContext
        }
    }
}

extension LangSmithContracts4.V1.Platform.Issues {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Issues.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPaginationTotal: String?

        public init(xPaginationTotal: String? = nil) {
            self.xPaginationTotal = xPaginationTotal
        }
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Activity {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case fixing
        case watching
        case completed
        case ignored
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery {
    public enum Activity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixing
        case watching
        case recurred
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case lastSeen = "last_seen"
        case lastUpdated = "last_updated"
        case traceCount = "trace_count"
        case severity
    }
}

extension LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders {
    public static var names: [String] { ["X-Pagination-Total"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPaginationTotal: values.xPaginationTotal)
    }

    public var values: Values { .init(xPaginationTotal: xPaginationTotal) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Pagination-Total")
        public var xPaginationTotal: String?

        public init(xPaginationTotal: String? = nil) {
            self.xPaginationTotal = xPaginationTotal
        }
    }
}
