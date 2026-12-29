public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.GatewayPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: LangSmithContracts4.V1.Platform.GatewayPolicies.Search.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> [LangSmith.GatewayPoliciesGatewayPolicyRecord]
        }
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Search: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/gateway-policies/search"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.GatewayPolicies.Search.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Search {
    public enum RequestValues {}
}

extension LangSmithContracts4.V1.Platform.GatewayPolicies.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var policyType: String?
        public var subjectMatcherKey: String?
        public var subjectMatcherValues: [String]?

        public init(policyType: String? = nil, subjectMatcherKey: String? = nil, subjectMatcherValues: [String]? = nil) {
            self.policyType = policyType
            self.subjectMatcherKey = subjectMatcherKey
            self.subjectMatcherValues = subjectMatcherValues
        }
    }
}
