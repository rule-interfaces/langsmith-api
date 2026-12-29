public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GatewayPolicies: GatewayPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.GatewayPoliciesListGatewayPoliciesResponse
        }
    }
}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies: HTTP.Interface {}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/platform/gateway-policies"
        HTTP.Query.form(LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var policyType: LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery.PolicyType?
        public var subjectMatcherKey: String?
        public var subjectMatcherValue: String?
        public var pageSize: Int64?
        public var cursor: String?

        public init(
            policyType: LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery.PolicyType? = nil,
            subjectMatcherKey: String? = nil,
            subjectMatcherValue: String? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil
        ) {
            self.policyType = policyType
            self.subjectMatcherKey = subjectMatcherKey
            self.subjectMatcherValue = subjectMatcherValue
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery.PolicyType {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Platform.GatewayPolicies.Request.ListQuery {
    public enum PolicyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case spendCap = "spend_cap"
        case defaultSpendCap = "default_spend_cap"
        case `guard`
        case routeConfig = "route_config"
        case modelFallback = "model_fallback"
        case rateLimit = "rate_limit"
        case defaultRateLimit = "default_rate_limit"
    }
}
