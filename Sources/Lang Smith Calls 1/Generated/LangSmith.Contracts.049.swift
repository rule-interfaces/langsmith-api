public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commands: Commands.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Sandboxes.Commands.Query { get }
            var output: LangSmithContracts.API.V2.Sandboxes.Commands.Output { get }
            func get(sandboxId: String, commandId: String) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistory
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands: HTTP.Interface {}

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
