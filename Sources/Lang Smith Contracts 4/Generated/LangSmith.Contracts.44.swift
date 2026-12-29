public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessPolicies: AccessPolicies.Interface, Sendable {
        public protocol Interface {
            func create(roleId: String, _ request: LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.Create) async throws(LangSmith.Failure)
            func delete(roleId: String, _ query: LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.DeleteQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/roles"
        \.roleId
        "access-policies"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/roles"
        \.roleId
        "access-policies"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request.DeleteQuery.self).minimum(1, "access_policy_ids") { $0.accessPolicyIds.count }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessPolicyIds: [String]?

        public init(accessPolicyIds: [String]? = nil) {
            self.accessPolicyIds = accessPolicyIds
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var accessPolicyIds: [String]

        public init(accessPolicyIds: [String]) {
            self.accessPolicyIds = accessPolicyIds
        }
    }
}
