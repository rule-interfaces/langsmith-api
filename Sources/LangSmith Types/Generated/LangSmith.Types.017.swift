public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBusinessBillingInfo: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: LangSmith.StripeCustomerAddress?

        public init(name: String, address: LangSmith.StripeCustomerAddress? = nil) {
            self.name = name
            self.address = address
        }
    }
}
