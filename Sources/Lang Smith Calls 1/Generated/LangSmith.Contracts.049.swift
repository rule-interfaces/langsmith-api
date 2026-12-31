public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commands: Commands.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Sandboxes.Commands.Query { get }
            var output: LangSmithContracts.API.V2.Sandboxes.Commands.Output { get }
            func create(sandboxId: String, _ request: LangSmithContracts.API.V2.Sandboxes.Commands.Request.Create) async throws(LangSmith.Failure) -> LangSmith.SandboxesStartCommandResponse
            func get(sandboxId: String, commandId: String) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistory
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "commands"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Commands.Request.Create.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/sandboxes/boxes/{}/service-urls", "api/v2/sandboxes/boxes/{}/status")
        "api/v2/sandboxes"
        \.sandboxId
        "commands"
        \.commandId
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var command: [String]
        public var commandId: String?
        public var keepAlive: Bool?
        public var onExit: LangSmith.SandboxesCommandExitWebhook?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var shell: String?
        public var stdin: IETF.RFC.`4648`.Base64.Bytes?
        public var timeoutSeconds: Int64?

        public init(
            command: [String],
            commandId: String? = nil,
            keepAlive: Bool? = nil,
            onExit: LangSmith.SandboxesCommandExitWebhook? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            shell: String? = nil,
            stdin: IETF.RFC.`4648`.Base64.Bytes? = nil,
            timeoutSeconds: Int64? = nil
        ) {
            self.command = command
            self.commandId = commandId
            self.keepAlive = keepAlive
            self.onExit = onExit
            self.runConfig = runConfig
            self.shell = shell
            self.stdin = stdin
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
