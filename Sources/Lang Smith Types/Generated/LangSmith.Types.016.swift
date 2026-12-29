public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBusinessInfoOutput: Hashable, Sendable, JSON.Coded {
        public var companyInfo: LangSmith.StripeBusinessBillingInfo?
        public var taxId: LangSmith.StripeTaxId?
        public var invoiceEmail: String?
        public var isBusiness: Bool?

        public init(companyInfo: LangSmith.StripeBusinessBillingInfo? = nil, taxId: LangSmith.StripeTaxId? = nil, invoiceEmail: String? = nil, isBusiness: Bool? = nil) {
            self.companyInfo = companyInfo
            self.taxId = taxId
            self.invoiceEmail = invoiceEmail
            self.isBusiness = isBusiness
        }
    }
}
