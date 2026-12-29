import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs {
    public struct Permissions: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs {
    public var permissions: LangSmith.Path.V1.Orgs.Permissions { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Permissions {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.PermissionResponse] { try await self.contract.v1.orgs.permissions.list() }
}
