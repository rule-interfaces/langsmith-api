public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthzInternalListAccessPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var accessPolicies: [LangSmith.AuthzInternalAccessPolicy]?

        public init(accessPolicies: [LangSmith.AuthzInternalAccessPolicy]? = nil) {
            self.accessPolicies = accessPolicies
        }
    }
}
