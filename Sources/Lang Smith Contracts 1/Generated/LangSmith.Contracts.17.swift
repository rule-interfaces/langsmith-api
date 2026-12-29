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
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var encrypted: LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted { get }
            func list(_ query: LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.WorkspaceSecret]
            func create(_ request: [LangSmith.SecretUpsert]) async throws(LangSmith.Failure) -> JSON
            func replace(
                key: String,
                _ request: LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.Replace
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders, LangSmith.WorkspaceSecret>
            func delete(key: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/secrets"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/secrets"
        HTTP.Body.json([LangSmith.SecretUpsert].self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/workspaces/current/secrets"
        \.key
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.Secrets.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders>, HTTP.Reply.JSON<LangSmith.WorkspaceSecret.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(LangSmith.WorkspaceSecret.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/secrets"
        \.key
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeConfigs: Bool?

        public init(includeConfigs: Bool? = nil) {
            self.includeConfigs = includeConfigs
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var configs: [LangSmith.SecretConfigInput]?

        public init(value: String? = nil, configs: [LangSmith.SecretConfigInput]? = nil) {
            self.value = value
            self.configs = configs
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets {
    public enum Reply {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
