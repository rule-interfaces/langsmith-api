import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs {
    public var current: LangSmith.Path.V1.Orgs.Current { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current {
    public func get() async throws(LangSmith.Failure) -> LangSmith.Organization { try await self.contract.v1.orgs.current.get() }
}
