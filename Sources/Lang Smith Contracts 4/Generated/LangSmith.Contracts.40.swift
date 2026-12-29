public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func accessPolicies(roleId: String, _ request: LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.Request.AccessPolicies) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.AccessPolicies: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/access-policies/roles"
        \.roleId
        "access-policies"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.Request.AccessPolicies.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicies: Hashable, Sendable, JSON.Coded {
        public var accessPolicyIds: [String]?

        public init(accessPolicyIds: [String]? = nil) {
            self.accessPolicyIds = accessPolicyIds
        }
    }
}
