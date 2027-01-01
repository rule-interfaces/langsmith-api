public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.StreamEvent, LangSmith.Failure>
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.Run: HTTP.Streaming {
    public typealias Part = LangSmith.StreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "execute/stream/start"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text, end: .part("event", ["exit", "ack_required"])) }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var command: [String]?
        public var commandId: String?
        public var cwd: String?
        public var env: [String: String]?
        public var idleTimeoutSeconds: Int64?
        public var killOnDisconnect: Bool?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var shell: String?
        public var stdin: IETF.RFC.`4648`.Base64.Bytes?
        public var stdinOpen: Bool?
        public var timeoutSeconds: Int64?
        public var ttlSeconds: Int64?

        public init(
            command: [String]? = nil,
            commandId: String? = nil,
            cwd: String? = nil,
            env: [String: String]? = nil,
            idleTimeoutSeconds: Int64? = nil,
            killOnDisconnect: Bool? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            shell: String? = nil,
            stdin: IETF.RFC.`4648`.Base64.Bytes? = nil,
            stdinOpen: Bool? = nil,
            timeoutSeconds: Int64? = nil,
            ttlSeconds: Int64? = nil
        ) {
            self.command = command
            self.commandId = commandId
            self.cwd = cwd
            self.env = env
            self.idleTimeoutSeconds = idleTimeoutSeconds
            self.killOnDisconnect = killOnDisconnect
            self.runConfig = runConfig
            self.shell = shell
            self.stdin = stdin
            self.stdinOpen = stdinOpen
            self.timeoutSeconds = timeoutSeconds
            self.ttlSeconds = ttlSeconds
        }
    }
}
