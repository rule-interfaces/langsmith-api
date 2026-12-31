public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeCustomerAddress: Hashable, Sendable, JSON.Coded {
        public var line1: String
        public var city: String
        public var postalCode: String
        public var country: String
        public var line2: String?
        public var state: String?

        public init(line1: String, city: String, postalCode: String, country: String, line2: String? = nil, state: String? = nil) {
            self.line1 = line1
            self.city = city
            self.postalCode = postalCode
            self.country = country
            self.line2 = line2
            self.state = state
        }
    }
}
