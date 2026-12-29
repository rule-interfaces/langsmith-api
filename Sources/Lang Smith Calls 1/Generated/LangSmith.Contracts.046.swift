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

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Volumes: Volumes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Sandboxes.Volumes.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeListResponse
            func create(
                _ request: LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders, LangSmith.SandboxesVolumeResponse>
            func get(volume: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse
            func update(volume: String, _ request: LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Update) async throws(LangSmith.Failure) -> LangSmith.SandboxesVolumeResponse
            func delete(volume: String) async throws(LangSmith.Failure)
            func clone(
                volume: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Clone
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders, LangSmith.SandboxesVolumeResponse>
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/volumes"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/volumes"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesVolumeResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesVolumeResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/volumes"
        \.volume
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sandboxes/volumes"
        \.volume
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/volumes"
        \.volume
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/volumes"
        \.volume
        "clone"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Volumes.Request.Clone.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesVolumeResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesVolumeResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var nameContains: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil, nameContains: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.nameContains = nameContains
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sizeBytes: Int64
        public var description: String?
        public var labels: [String: String]?

        public init(name: String, sizeBytes: Int64, description: String? = nil, labels: [String: String]? = nil) {
            self.name = name
            self.sizeBytes = sizeBytes
            self.description = description
            self.labels = labels
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var labels: [String: String]?

        public init(description: String? = nil, labels: [String: String]? = nil) {
            self.description = description
            self.labels = labels
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var labels: [String: String]?

        public init(name: String, description: String? = nil, labels: [String: String]? = nil) {
            self.name = name
            self.description = description
            self.labels = labels
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply {
    public struct CloneHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Volumes.Reply.CloneHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
