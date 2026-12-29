public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts3.V1.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LsUserId: LsUserId.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> String
        }
    }
}

extension LangSmithContracts3.V1.Me.LsUserId: HTTP.Interface {}

extension LangSmithContracts3.V1.Me.LsUserId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/me/ls_user_id"
    }
}
