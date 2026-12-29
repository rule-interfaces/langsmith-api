public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GatewayPolicies: GatewayPolicies.Interface, Sendable {
        public protocol Interface {
            var search: LangSmithContracts4.V1.Platform.GatewayPolicies.Search { get }
            func list(_ query: LangSmithContracts4.V1.Platform.GatewayPolicies.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.GatewayPoliciesGatewayPolicyRecord]
            func create(_ request: LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Create) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesGatewayPolicyRecord
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/gateway-policies"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.GatewayPolicies.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/gateway-policies"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/gateway-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/gateway-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.GatewayPolicies.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/gateway-policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var policyType: String?
        public var subjectMatcherKey: String?
        public var subjectMatcherValue: String?

        public init(policyType: String? = nil, subjectMatcherKey: String? = nil, subjectMatcherValue: String? = nil) {
            self.policyType = policyType
            self.subjectMatcherKey = subjectMatcherKey
            self.subjectMatcherValue = subjectMatcherValue
        }
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var config: JSON?
        public var description: String?
        public var enabled: Bool?
        public var name: String?
        public var policyType: String?
        public var priority: Int64?
        public var subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]?

        public init(
            action: String? = nil,
            config: JSON? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            name: String? = nil,
            policyType: String? = nil,
            priority: Int64? = nil,
            subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]? = nil
        ) {
            self.action = action
            self.config = config
            self.description = description
            self.enabled = enabled
            self.name = name
            self.policyType = policyType
            self.priority = priority
            self.subjectMatchers = subjectMatchers
        }
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var config: JSON?
        public var description: String?
        public var enabled: Bool?
        public var name: String?
        public var priority: Int64?
        public var subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]?

        public init(
            action: String? = nil,
            config: JSON? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            subjectMatchers: [LangSmith.GatewayPoliciesSubjectMatcher]? = nil
        ) {
            self.action = action
            self.config = config
            self.description = description
            self.enabled = enabled
            self.name = name
            self.priority = priority
            self.subjectMatchers = subjectMatchers
        }
    }
}
