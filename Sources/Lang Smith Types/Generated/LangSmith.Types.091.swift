public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake)
    public struct GatewayPoliciesListGatewayPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.GatewayPoliciesGatewayPolicyRecord]
        public var nextCursor: String?

        public init(items: [LangSmith.GatewayPoliciesGatewayPolicyRecord], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
