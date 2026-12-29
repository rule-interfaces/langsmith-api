public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet {
    public struct Orgs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var orgs: LangSmith.Path.V1.Fleet.Orgs { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Orgs {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.OrgsListOrgsResponse {
        try await self.contract.v1.fleet.orgs.list(LangSmithContracts4.V1.Fleet.Orgs.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }
}
