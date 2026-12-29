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

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registries: Registries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts.API.V2.Sandboxes.Registries.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryListResponse
            func create(
                _ request: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders, LangSmith.SandboxesRegistryResponse>
            func get(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryResponse
            func update(name: String, _ request: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update) async throws(LangSmith.Failure) -> LangSmith.SandboxesRegistryResponse
            func delete(name: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Registries.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/registries"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Registries.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/registries"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesRegistryResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesRegistryResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/registries"
        \.name
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sandboxes/registries"
        \.name
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/registries"
        \.name
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var limit: Int64?
        public var offset: Int64?
        public var nameContains: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil, limit: Int64? = nil, offset: Int64? = nil, nameContains: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.limit = limit
            self.offset = offset
            self.nameContains = nameContains
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.AuthType?
        public var awsRoleArn: String?
        public var password: String?
        public var username: String?

        public init(
            name: String,
            url: String,
            authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.AuthType? = nil,
            awsRoleArn: String? = nil,
            password: String? = nil,
            username: String? = nil
        ) {
            self.name = name
            self.url = url
            self.authType = authType
            self.awsRoleArn = awsRoleArn
            self.password = password
            self.username = username
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update.AuthType?
        public var awsRoleArn: String?
        public var name: String?
        public var password: String?
        public var url: String?
        public var username: String?

        public init(
            authType: LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update.AuthType? = nil,
            awsRoleArn: String? = nil,
            name: String? = nil,
            password: String? = nil,
            url: String? = nil,
            username: String? = nil
        ) {
            self.authType = authType
            self.awsRoleArn = awsRoleArn
            self.name = name
            self.password = password
            self.url = url
            self.username = username
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCKER_CONFIG": .dockerConfig
            case "AWS_ROLE": .awsRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dockerConfig: "DOCKER_CONFIG"
        case .awsRole: "AWS_ROLE"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request.Create {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dockerConfig
        case awsRole
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCKER_CONFIG": .dockerConfig
            case "AWS_ROLE": .awsRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dockerConfig: "DOCKER_CONFIG"
        case .awsRole: "AWS_ROLE"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Registries.Request.Update {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dockerConfig
        case awsRole
        case other(String)
    }
}
