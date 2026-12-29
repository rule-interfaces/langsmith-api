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
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotListResponse
            func create(
                _ request: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders, LangSmith.SandboxesSnapshotResponse>
            func get(snapshotId: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotResponse
            func delete(snapshotId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/snapshots"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/snapshots"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesSnapshotResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesSnapshotResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.GetSnapshotId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/snapshots"
        \.snapshotId
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/snapshots"
        \.snapshotId
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var limit: Int64?
        public var offset: Int64?
        public var nameContains: String?
        public var status: String?
        public var createdBy: String?
        public var label: [String]?
        public var sortBy: String?
        public var sortOrder: String?
        public var sortDirection: String?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            nameContains: String? = nil,
            status: String? = nil,
            createdBy: String? = nil,
            label: [String]? = nil,
            sortBy: String? = nil,
            sortOrder: String? = nil,
            sortDirection: String? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.limit = limit
            self.offset = offset
            self.nameContains = nameContains
            self.status = status
            self.createdBy = createdBy
            self.label = label
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.sortDirection = sortDirection
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dockerImage: String
        public var fsCapacityBytes: Int64
        public var name: String
        public var architecture: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.Architecture?
        public var description: String?
        public var labels: [String: String]?
        public var nestedVirtualization: Bool?
        public var registryId: String?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var startupCommand: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.StartupCommand?
        public var tag: String?

        public init(
            dockerImage: String,
            fsCapacityBytes: Int64,
            name: String,
            architecture: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.Architecture? = nil,
            description: String? = nil,
            labels: [String: String]? = nil,
            nestedVirtualization: Bool? = nil,
            registryId: String? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            startupCommand: LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.StartupCommand? = nil,
            tag: String? = nil
        ) {
            self.dockerImage = dockerImage
            self.fsCapacityBytes = fsCapacityBytes
            self.name = name
            self.architecture = architecture
            self.description = description
            self.labels = labels
            self.nestedVirtualization = nestedVirtualization
            self.registryId = registryId
            self.runConfig = runConfig
            self.startupCommand = startupCommand
            self.tag = tag
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amd64": .amd64
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amd64: "amd64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create.StartupCommand {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Request.Create {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Snapshots.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
