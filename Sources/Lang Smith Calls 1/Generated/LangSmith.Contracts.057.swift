public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            var stream: LangSmithContracts.API.V2.Sandboxes.Execute.Stream { get }
            var ws: LangSmithContracts.API.V2.Sandboxes.Execute.Ws { get }
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Execute.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "execute"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Execute.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var command: [String]?
        public var cwd: String?
        public var env: [String: String]?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var shell: String?
        public var timeoutSeconds: Int64?

        public init(command: [String]? = nil, cwd: String? = nil, env: [String: String]? = nil, runConfig: LangSmith.SandboxapiRunConfig? = nil, shell: String? = nil, timeoutSeconds: Int64? = nil) {
            self.command = command
            self.cwd = cwd
            self.env = env
            self.runConfig = runConfig
            self.shell = shell
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
