public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet {
    public struct Users: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var users: LangSmith.Path.V1.Fleet.Users { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Users {
    public func list(search: String? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.UsersListResponse {
        try await self.contract.v1.fleet.users.list(LangSmithContracts4.V1.Fleet.Users.Request.ListQuery(search: search, pageSize: pageSize, cursor: cursor))
    }
}
