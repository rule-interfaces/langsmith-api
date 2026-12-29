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
    public struct Boxes: Boxes.Interface, Sendable {
        public protocol Interface {
            var batchDelete: LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete { get }
            var serviceUrls: LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls { get }
            var status: LangSmithContracts.API.V2.Sandboxes.Boxes.Status { get }
            func get(_ query: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxListResponse
            func create(
                _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders, LangSmith.SandboxesSandboxResponse>
            func get(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse
            func update(name: String, _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxResponse
            func delete(name: String) async throws(LangSmith.Failure)
            func downloadUrl(name: String, _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl) async throws(LangSmith.Failure) -> LangSmith.SandboxesDownloadURLResponse
            func serviceUrl(name: String, _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl) async throws(LangSmith.Failure) -> LangSmith.SandboxesServiceURLResponse
            func snapshot(
                name: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders, LangSmith.SandboxesSnapshotResponse>
            func start(
                name: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Start
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders, LangSmith.SandboxesSandboxResponse>
            func stop(name: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/boxes"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesSandboxResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesSandboxResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/boxes"
        \.name
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sandboxes/boxes"
        \.name
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/boxes"
        \.name
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.DownloadUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        \.name
        "download-url"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        \.name
        "service-url"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        \.name
        "snapshot"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesSnapshotResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesSnapshotResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        \.name
        "start"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Start.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders>, HTTP.Reply.JSON<LangSmith.SandboxesSandboxResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders.self), HTTP.Reply.JSON(LangSmith.SandboxesSandboxResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes"
        \.name
        "stop"
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var limit: Int64?
        public var offset: Int64?
        public var nameContains: String?
        public var status: String?
        public var tagValueId: [String]?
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
            tagValueId: [String]? = nil,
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
            self.tagValueId = tagValueId
            self.createdBy = createdBy
            self.label = label
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.sortDirection = sortDirection
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessDelegation: LangSmith.SandboxesAccessDelegation?
        public var architecture: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.Architecture?
        public var cpuMillicores: Int64?
        public var deleteAfterStopSeconds: Int64?
        public var envVars: [String: String]?
        public var fsCapacityBytes: Int64?
        public var idleTtlSeconds: Int64?
        public var labels: [String: String]?
        public var memBytes: Int64?
        public var mountConfig: LangSmith.SandboxesSandboxMountConfig?
        public var name: String?
        public var nestedVirtualization: Bool?
        public var persistent: Bool?
        public var preserveMemoryOnStop: Bool?
        public var proxyConfig: LangSmith.SandboxesProxyConfig?
        public var restoreMemory: Bool?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var snapshot: String?
        public var snapshotId: String?
        public var snapshotName: String?
        public var startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.StartupCommand?
        public var tagValueIds: [String]?
        public var vcpus: Int64?
        public var volumes: [LangSmith.SandboxesVolumeMountRequest]?

        public init(
            accessDelegation: LangSmith.SandboxesAccessDelegation? = nil,
            architecture: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.Architecture? = nil,
            cpuMillicores: Int64? = nil,
            deleteAfterStopSeconds: Int64? = nil,
            envVars: [String: String]? = nil,
            fsCapacityBytes: Int64? = nil,
            idleTtlSeconds: Int64? = nil,
            labels: [String: String]? = nil,
            memBytes: Int64? = nil,
            mountConfig: LangSmith.SandboxesSandboxMountConfig? = nil,
            name: String? = nil,
            nestedVirtualization: Bool? = nil,
            persistent: Bool? = nil,
            preserveMemoryOnStop: Bool? = nil,
            proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
            restoreMemory: Bool? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            snapshot: String? = nil,
            snapshotId: String? = nil,
            snapshotName: String? = nil,
            startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.StartupCommand? = nil,
            tagValueIds: [String]? = nil,
            vcpus: Int64? = nil,
            volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil
        ) {
            self.accessDelegation = accessDelegation
            self.architecture = architecture
            self.cpuMillicores = cpuMillicores
            self.deleteAfterStopSeconds = deleteAfterStopSeconds
            self.envVars = envVars
            self.fsCapacityBytes = fsCapacityBytes
            self.idleTtlSeconds = idleTtlSeconds
            self.labels = labels
            self.memBytes = memBytes
            self.mountConfig = mountConfig
            self.name = name
            self.nestedVirtualization = nestedVirtualization
            self.persistent = persistent
            self.preserveMemoryOnStop = preserveMemoryOnStop
            self.proxyConfig = proxyConfig
            self.restoreMemory = restoreMemory
            self.runConfig = runConfig
            self.snapshot = snapshot
            self.snapshotId = snapshotId
            self.snapshotName = snapshotName
            self.startupCommand = startupCommand
            self.tagValueIds = tagValueIds
            self.vcpus = vcpus
            self.volumes = volumes
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cpuMillicores: Int64?
        public var deleteAfterStopSeconds: Int64?
        public var fsCapacityBytes: Int64?
        public var idleTtlSeconds: Int64?
        public var memBytes: Int64?
        public var name: String?
        public var proxyConfig: LangSmith.SandboxesProxyConfig?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update.StartupCommand?
        public var tagValueIds: [String]?
        public var vcpus: Int64?

        public init(
            cpuMillicores: Int64? = nil,
            deleteAfterStopSeconds: Int64? = nil,
            fsCapacityBytes: Int64? = nil,
            idleTtlSeconds: Int64? = nil,
            memBytes: Int64? = nil,
            name: String? = nil,
            proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update.StartupCommand? = nil,
            tagValueIds: [String]? = nil,
            vcpus: Int64? = nil
        ) {
            self.cpuMillicores = cpuMillicores
            self.deleteAfterStopSeconds = deleteAfterStopSeconds
            self.fsCapacityBytes = fsCapacityBytes
            self.idleTtlSeconds = idleTtlSeconds
            self.memBytes = memBytes
            self.name = name
            self.proxyConfig = proxyConfig
            self.runConfig = runConfig
            self.startupCommand = startupCommand
            self.tagValueIds = tagValueIds
            self.vcpus = vcpus
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DownloadUrl: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var contentDisposition: String?
        public var contentType: String?
        public var cspSandbox: Bool?
        public var cspSandboxFlags: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSandboxFlags]?
        public var cspSourceBundles: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSourceBundles]?
        public var expiresInSeconds: Int64?

        public init(
            path: String,
            contentDisposition: String? = nil,
            contentType: String? = nil,
            cspSandbox: Bool? = nil,
            cspSandboxFlags: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSandboxFlags]? = nil,
            cspSourceBundles: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSourceBundles]? = nil,
            expiresInSeconds: Int64? = nil
        ) {
            self.path = path
            self.contentDisposition = contentDisposition
            self.contentType = contentType
            self.cspSandbox = cspSandbox
            self.cspSandboxFlags = cspSandboxFlags
            self.cspSourceBundles = cspSourceBundles
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceUrl: Hashable, Sendable, JSON.Coded {
        public var access: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl.Access?
        public var embedOrigins: [String]?
        public var expiresInSeconds: Int64?
        public var port: Int64?

        public init(access: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl.Access? = nil, embedOrigins: [String]? = nil, expiresInSeconds: Int64? = nil, port: Int64? = nil) {
            self.access = access
            self.embedOrigins = embedOrigins
            self.expiresInSeconds = expiresInSeconds
            self.port = port
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var checkpoint: String?
        public var confirmAllowSnapshotSecretValues: Bool?
        public var description: String?
        public var dockerImage: String?
        public var fsCapacityBytes: Int64?
        public var imageConfig: LangSmith.SandboxesSnapshotImageConfig?
        public var include: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.Include]?
        public var includeMemory: Bool?
        public var labels: [String: String]?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.StartupCommand?
        public var tag: String?

        public init(
            name: String,
            checkpoint: String? = nil,
            confirmAllowSnapshotSecretValues: Bool? = nil,
            description: String? = nil,
            dockerImage: String? = nil,
            fsCapacityBytes: Int64? = nil,
            imageConfig: LangSmith.SandboxesSnapshotImageConfig? = nil,
            include: [LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.Include]? = nil,
            includeMemory: Bool? = nil,
            labels: [String: String]? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            startupCommand: LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.StartupCommand? = nil,
            tag: String? = nil
        ) {
            self.name = name
            self.checkpoint = checkpoint
            self.confirmAllowSnapshotSecretValues = confirmAllowSnapshotSecretValues
            self.description = description
            self.dockerImage = dockerImage
            self.fsCapacityBytes = fsCapacityBytes
            self.imageConfig = imageConfig
            self.include = include
            self.includeMemory = includeMemory
            self.labels = labels
            self.runConfig = runConfig
            self.startupCommand = startupCommand
            self.tag = tag
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var discardMemory: Bool?
        public var volumes: [LangSmith.SandboxesVolumeMountRequest]?

        public init(discardMemory: Bool? = nil, volumes: [LangSmith.SandboxesVolumeMountRequest]? = nil) {
            self.discardMemory = discardMemory
            self.volumes = volumes
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply {
    public struct SnapshotHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply {
    public struct StartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.Architecture {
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

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create.StartupCommand {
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

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Create {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update.StartupCommand {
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

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Update {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSandboxFlags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow-downloads": .allowDownloads
            case "allow-forms": .allowForms
            case "allow-modals": .allowModals
            case "allow-orientation-lock": .allowOrientationLock
            case "allow-pointer-lock": .allowPointerLock
            case "allow-popups": .allowPopups
            case "allow-presentation": .allowPresentation
            case "allow-scripts": .allowScripts
            case "allow-top-navigation-by-user-activation": .allowTopNavigationByUserActivation
            case "allow-same-origin": .allowSameOrigin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowDownloads: "allow-downloads"
        case .allowForms: "allow-forms"
        case .allowModals: "allow-modals"
        case .allowOrientationLock: "allow-orientation-lock"
        case .allowPointerLock: "allow-pointer-lock"
        case .allowPopups: "allow-popups"
        case .allowPresentation: "allow-presentation"
        case .allowScripts: "allow-scripts"
        case .allowTopNavigationByUserActivation: "allow-top-navigation-by-user-activation"
        case .allowSameOrigin: "allow-same-origin"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl.CspSourceBundles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cdnjs": .cdnjs
            case "google-fonts": .googleFonts
            case "jsdelivr": .jsdelivr
            case "unpkg": .unpkg
            case "none": .none
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cdnjs: "cdnjs"
        case .googleFonts: "google-fonts"
        case .jsdelivr: "jsdelivr"
        case .unpkg: "unpkg"
        case .none: "none"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl {
    public enum CspSandboxFlags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowDownloads
        case allowForms
        case allowModals
        case allowOrientationLock
        case allowPointerLock
        case allowPopups
        case allowPresentation
        case allowScripts
        case allowTopNavigationByUserActivation
        case allowSameOrigin
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.DownloadUrl {
    public enum CspSourceBundles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cdnjs
        case googleFonts
        case jsdelivr
        case unpkg
        case none
        case any
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "workspace": .workspace
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restricted: "restricted"
        case .workspace: "workspace"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.ServiceUrl {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case workspace
        case off
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "mounts": .mounts
            case "proxy_config": .proxyConfig
            case "env_vars": .envVars
            case "resources": .resources
            case "lifecycle": .lifecycle
            case "labels": .labels
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .mounts: "mounts"
        case .proxyConfig: "proxy_config"
        case .envVars: "env_vars"
        case .resources: "resources"
        case .lifecycle: "lifecycle"
        case .labels: "labels"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot.StartupCommand {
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

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case mounts
        case proxyConfig
        case envVars
        case resources
        case lifecycle
        case labels
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Request.Snapshot {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.SnapshotHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Reply.StartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
