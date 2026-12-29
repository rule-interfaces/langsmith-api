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
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TracingViews: TracingViews.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts4.V1.Platform.TracingViews.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.CustomviewsListTracingViewsResponse
            func create(
                _ request: LangSmithContracts4.V1.Platform.TracingViews.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders, LangSmith.CustomviewsTracingView>
            func get(viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.CustomviewsTracingView
            func update(
                viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.TracingViews.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.CustomviewsTracingView
            func delete(viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.TracingViews.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/tracing-views"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.TracingViews.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/tracing-views"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.TracingViews.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.CustomviewsTracingView.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.CustomviewsTracingView.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/tracing-views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/tracing-views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.TracingViews.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/tracing-views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.TracingViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?
        public var pageSize: Int64?
        public var cursor: String?

        public init(agentId: String? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.agentId = agentId
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var compiled: String
        public var name: String
        public var source: String
        public var agentId: String?
        public var runtimeVersion: Int64?

        public init(compiled: String, name: String, source: String, agentId: String? = nil, runtimeVersion: Int64? = nil) {
            self.compiled = compiled
            self.name = name
            self.source = source
            self.agentId = agentId
            self.runtimeVersion = runtimeVersion
        }
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var compiled: String?
        public var name: String?
        public var runtimeVersion: Int64?
        public var source: String?

        public init(compiled: String? = nil, name: String? = nil, runtimeVersion: Int64? = nil, source: String? = nil) {
            self.compiled = compiled
            self.name = name
            self.runtimeVersion = runtimeVersion
            self.source = source
        }
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.TracingViews.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
