public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripePaymentMethodInfo: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var last4: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var email: String?

        public init(brand: String? = nil, last4: String? = nil, expMonth: Int64? = nil, expYear: Int64? = nil, email: String? = nil) {
            self.brand = brand
            self.last4 = last4
            self.expMonth = expMonth
            self.expYear = expYear
            self.email = email
        }
    }
}
