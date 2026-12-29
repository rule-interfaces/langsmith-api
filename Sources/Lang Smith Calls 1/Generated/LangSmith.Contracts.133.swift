import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces {
    public struct Pending: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces {
    public var pending: LangSmith.Path.V1.Workspaces.Pending { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Pending {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.Tenant] { try await self.contract.v1.workspaces.pending.list() }
}
