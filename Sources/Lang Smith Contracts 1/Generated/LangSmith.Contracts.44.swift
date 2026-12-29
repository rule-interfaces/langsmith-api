public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BusinessInfo: BusinessInfo.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.StripeBusinessInfoOutput
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.BusinessInfo: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/business-info"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/business-info"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.BusinessInfo {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
