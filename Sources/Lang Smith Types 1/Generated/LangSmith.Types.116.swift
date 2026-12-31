public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfoCustomerInfo: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var customerName: String?

        public init(customerId: String? = nil, customerName: String? = nil) {
            self.customerId = customerId
            self.customerName = customerName
        }
    }
}
