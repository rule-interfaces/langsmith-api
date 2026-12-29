public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current {
    public struct BusinessInfo: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var businessInfo: LangSmith.Path.V1.Orgs.Current.BusinessInfo { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.BusinessInfo {
    public func get() async throws(LangSmith.Failure) -> LangSmith.StripeBusinessInfoOutput { try await self.contract.v1.orgs.current.businessInfo.get() }

    public func create(
        companyInfo: LangSmith.StripeBusinessBillingInfo? = nil,
        taxId: LangSmith.StripeTaxId? = nil,
        invoiceEmail: String? = nil,
        isBusiness: Bool? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.businessInfo.create(
            LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Request.Create(companyInfo: companyInfo, taxId: taxId, invoiceEmail: invoiceEmail, isBusiness: isBusiness)
        )
    }
}
