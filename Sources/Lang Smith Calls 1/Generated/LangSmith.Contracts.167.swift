public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct StripeCheckoutSession: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var stripeCheckoutSession: LangSmith.Path.V1.Orgs.Current.StripeCheckoutSession { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.StripeCheckoutSession {
    public func create(amountCents: Int64, successPath: String) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.stripeCheckoutSession.create(
            LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Request.Create(amountCents: amountCents, successPath: successPath)
        )
    }
}
