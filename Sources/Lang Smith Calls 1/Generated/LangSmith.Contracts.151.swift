public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct PaymentMethod: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var paymentMethod: LangSmith.Path.V1.Orgs.Current.PaymentMethod { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.PaymentMethod {
    public func create(billingInfo: LangSmith.StripeCustomerBillingInfo, setupIntent: String) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.paymentMethod.create(LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Request.Create(billingInfo: billingInfo, setupIntent: setupIntent))
    }
}
