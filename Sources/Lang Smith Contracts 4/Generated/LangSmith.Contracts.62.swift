import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(sessionId: String, _ query: LangSmithContracts4.V1.Platform.Sessions.Users.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.EndusersListResponse
            func create(
                sessionId: String,
                _ request: LangSmithContracts4.V1.Platform.Sessions.Users.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders, LangSmith.EndusersUser>
            func get(sessionId: String, userId: String) async throws(LangSmith.Failure) -> LangSmith.EndusersUser
            func update(sessionId: String, userId: String, _ request: LangSmithContracts4.V1.Platform.Sessions.Users.Request.Update) async throws(LangSmith.Failure) -> LangSmith.EndusersUser
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Sessions.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/sessions"
        \.sessionId
        "users"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Sessions.Users.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/sessions"
        \.sessionId
        "users"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Sessions.Users.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.EndusersUser.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.EndusersUser.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/sessions"
        \.sessionId
        "users"
        \.userId
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/sessions"
        \.sessionId
        "users"
        \.userId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Sessions.Users.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var userIdPrefix: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil, userIdPrefix: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.userIdPrefix = userIdPrefix
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var traits: JSON?

        public init(userId: String, traits: JSON? = nil) {
            self.userId = userId
            self.traits = traits
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var traits: JSON

        public init(traits: JSON) {
            self.traits = traits
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
