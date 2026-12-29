public import JSON
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct Plan: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var plan: LangSmith.Path.V1.Orgs.Current.Plan { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Plan {
    public func create(tier: LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create.Tier, displayName: String? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.plan.create(LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create(tier: tier, displayName: displayName))
    }
}
