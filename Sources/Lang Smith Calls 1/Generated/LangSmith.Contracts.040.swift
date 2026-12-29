public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browsers: Browsers.Interface, Sendable {
        public protocol Interface {
            var attachments: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments { get }
            var extensions: LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions { get }
            func create(_ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Request.Create) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserResponse
            func get(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Request.Create.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/browsers"
        \.name
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deleteAfterStopSeconds: Int64?
        public var hidpi: Bool?
        public var idleTtlSeconds: Int64?
        public var memBytes: Int64?
        public var name: String?
        public var proxyConfig: LangSmith.SandboxesProxyConfig?
        public var vcpus: Int64?

        public init(
            deleteAfterStopSeconds: Int64? = nil,
            hidpi: Bool? = nil,
            idleTtlSeconds: Int64? = nil,
            memBytes: Int64? = nil,
            name: String? = nil,
            proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
            vcpus: Int64? = nil
        ) {
            self.deleteAfterStopSeconds = deleteAfterStopSeconds
            self.hidpi = hidpi
            self.idleTtlSeconds = idleTtlSeconds
            self.memBytes = memBytes
            self.name = name
            self.proxyConfig = proxyConfig
            self.vcpus = vcpus
        }
    }
}
