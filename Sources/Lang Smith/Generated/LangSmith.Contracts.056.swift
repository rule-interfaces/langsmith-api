public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet {
    public struct Secrets: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var secrets: LangSmith.Path.V1.Fleet.Secrets { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Secrets {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SecretsListResponse {
        try await self.contract.v1.fleet.secrets.list(LangSmithContracts4.V1.Fleet.Secrets.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }

    public func create(_ request: [LangSmith.SecretsBulkUpsertItem]) async throws(LangSmith.Failure) { try await self.contract.v1.fleet.secrets.create(request) }
}
