public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kill: Kill.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesExecStreamExit
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "execute/stream/kill"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var commandId: String?

        public init(commandId: String? = nil) {
            self.commandId = commandId
        }
    }
}
