public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Boxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxStatusResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Status: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/boxes"
        \.name
        "status"
    }
}
