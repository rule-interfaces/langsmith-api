import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tunnel: Tunnel.Interface, Sendable {
        public protocol Interface {
            func get(sandboxId: String, _ headers: LangSmithContracts.API.V2.Sandboxes.Tunnel.Request.GetHeaders) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/sandboxes/boxes/{}",
            "api/v2/sandboxes/browsers/{}",
            "api/v2/sandboxes/registries/{}",
            "api/v2/sandboxes/snapshots-by-name/{}",
            "api/v2/sandboxes/snapshots/{}",
            "api/v2/sandboxes/volumes/{}"
        )
        "api/v2/sandboxes"
        \.sandboxId
        "tunnel"
        HTTP.Header.record(LangSmithContracts.API.V2.Sandboxes.Tunnel.Request.GetHeaders.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSandboxPort: Int64?

        public init(xSandboxPort: Int64? = nil) {
            self.xSandboxPort = xSandboxPort
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel.Request.GetHeaders {
    public static var names: [String] { ["X-Sandbox-Port"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSandboxPort: values.xSandboxPort)
    }

    public var values: Values { .init(xSandboxPort: xSandboxPort) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Tunnel.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Sandbox-Port")
        public var xSandboxPort: Int64?

        public init(xSandboxPort: Int64? = nil) {
            self.xSandboxPort = xSandboxPort
        }
    }
}
