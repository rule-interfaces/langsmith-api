public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessPolicies: AccessPolicies.Interface, Sendable {
        public protocol Interface {
            var roles: LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.AuthzInternalListAccessPoliciesResponse
            func create(_ request: LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Create) async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicyCreateResponse
            func get(accessPolicyId: String) async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicy
            func update(
                accessPolicyId: String,
                _ request: LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.AuthzInternalAccessPolicy
            func delete(accessPolicyId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/access-policies"
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/access-policies"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.GetAccessPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/access-policies"
        \.accessPolicyId
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/orgs/current/access-policies"
        \.accessPolicyId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/access-policies"
        \.accessPolicyId
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conditionGroups: [LangSmith.AuthzInternalConditionGroup]?
        public var description: String?
        public var effect: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var roleIds: [String]?

        public init(
            conditionGroups: [LangSmith.AuthzInternalConditionGroup]? = nil,
            description: String? = nil,
            effect: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            roleIds: [String]? = nil
        ) {
            self.conditionGroups = conditionGroups
            self.description = description
            self.effect = effect
            self.expiresAt = expiresAt
            self.name = name
            self.roleIds = roleIds
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var conditionGroups: [LangSmith.AuthzInternalConditionGroup]?
        public var description: String?
        public var effect: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        public init(
            conditionGroups: [LangSmith.AuthzInternalConditionGroup]? = nil,
            description: String? = nil,
            effect: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil
        ) {
            self.conditionGroups = conditionGroups
            self.description = description
            self.effect = effect
            self.expiresAt = expiresAt
            self.name = name
        }
    }
}
