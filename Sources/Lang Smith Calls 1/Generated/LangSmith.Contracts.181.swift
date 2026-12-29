import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs {
    public struct Pending: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs {
    public var pending: LangSmith.Path.V1.Orgs.Pending { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Pending {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.OrganizationPGSchemaSlim] { try await self.contract.v1.orgs.pending.list() }
}
