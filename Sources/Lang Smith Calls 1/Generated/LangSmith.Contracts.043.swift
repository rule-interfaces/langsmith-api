public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SnapshotsByName: SnapshotsByName.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(LangSmith.Failure) -> LangSmith.SandboxesSnapshotNameResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.SnapshotsByName: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.SnapshotsByName.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/snapshots-by-name"
        \.name
    }
}
