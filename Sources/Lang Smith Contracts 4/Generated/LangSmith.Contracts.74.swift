public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Fleet.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(tenantId: String, id: String) async throws(LangSmith.Failure) -> LangSmith.UsersUserRef
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Tenants.Users: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Tenants.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/tenants"
        \.tenantId
        "users"
        \.id
    }
}
