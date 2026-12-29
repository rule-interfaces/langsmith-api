public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Workspaces.Current.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [LangSmith.PendingIdentityCreate]) async throws(LangSmith.Failure) -> [LangSmith.WorkspaceInviteResult]
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Batch: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Members.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/members/batch"
        HTTP.Body.json([LangSmith.PendingIdentityCreate].self)
    }
}
