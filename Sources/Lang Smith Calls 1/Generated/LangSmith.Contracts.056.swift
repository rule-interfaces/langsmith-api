public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes.Execute {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ws: Ws.Interface, Sendable {
        public protocol Interface {
            func get(sandboxId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Ws: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Ws.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes"
        \.sandboxId
        "execute/ws"
    }
}
