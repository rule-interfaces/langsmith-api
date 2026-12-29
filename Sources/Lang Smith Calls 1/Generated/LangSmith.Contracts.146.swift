import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct Billing: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var billing: LangSmith.Path.V1.Orgs.Current.Billing { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Billing {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationBillingInfo { try await self.contract.v1.orgs.current.billing.get() }
}
