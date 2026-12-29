public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var boxes: LangSmithContracts.API.V2.Sandboxes.Boxes { get }
            var browsers: LangSmithContracts.API.V2.Sandboxes.Browsers { get }
            var registries: LangSmithContracts.API.V2.Sandboxes.Registries { get }
            var snapshots: LangSmithContracts.API.V2.Sandboxes.Snapshots { get }
            var snapshotsByName: LangSmithContracts.API.V2.Sandboxes.SnapshotsByName { get }
            var usage: LangSmithContracts.API.V2.Sandboxes.Usage { get }
            var volumes: LangSmithContracts.API.V2.Sandboxes.Volumes { get }
            var commands: LangSmithContracts.API.V2.Sandboxes.Commands { get }
            var download: LangSmithContracts.API.V2.Sandboxes.Download { get }
            var execute: LangSmithContracts.API.V2.Sandboxes.Execute { get }
            var networkLogs: LangSmithContracts.API.V2.Sandboxes.NetworkLogs { get }
            var tunnel: LangSmithContracts.API.V2.Sandboxes.Tunnel { get }
            func glob(sandboxId: String, _ request: LangSmithContracts.API.V2.Sandboxes.Request.Glob) async throws(LangSmith.Failure) -> LangSmith.SandboxesGlobResponse
            func grep(sandboxId: String, _ request: LangSmithContracts.API.V2.Sandboxes.Request.Grep) async throws(LangSmith.Failure) -> LangSmith.SandboxesGrepResponse
            func upload(
                sandboxId: String,
                _ query: LangSmithContracts.API.V2.Sandboxes.Request.UploadQuery,
                _ request: LangSmithContracts.API.V2.Sandboxes.Request.Upload
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesUploadResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Glob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "glob"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Request.Glob.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Grep: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "grep"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Request.Grep.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "upload"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Request.UploadQuery.self)
        HTTP.Body.multipart(LangSmithContracts.API.V2.Sandboxes.Request.Upload.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Glob: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var path: String?
        public var pattern: String?

        public init(limit: Int64? = nil, path: String? = nil, pattern: String? = nil) {
            self.limit = limit
            self.path = path
            self.pattern = pattern
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grep: Hashable, Sendable, JSON.Coded {
        public var glob: String?
        public var limit: Int64?
        public var path: String?
        public var pattern: String?

        public init(glob: String? = nil, limit: Int64? = nil, path: String? = nil, pattern: String? = nil) {
            self.glob = glob
            self.limit = limit
            self.path = path
            self.pattern = pattern
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
