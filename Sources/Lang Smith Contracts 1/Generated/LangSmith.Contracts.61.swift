public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TracingKeys: TracingKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.TracingKeyListResponse
            func create(
                _ request: LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders, LangSmith.APIKeyCreateResponse>
            func get(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse
            func delete(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/tracing-keys"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/tracing-keys"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.APIKeyCreateResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.APIKeyCreateResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/tracing-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/tracing-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var pageSize: Int64?
        public var cursor: String?

        public init(workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.workspaceIds = workspaceIds
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var description: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], description: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.workspaces = workspaces
            self.description = description
            self.expiresAt = expiresAt
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys {
    public enum Reply {}
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
