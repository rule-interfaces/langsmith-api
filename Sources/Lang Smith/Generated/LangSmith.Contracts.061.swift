public import Coder
public import IETF_RFC_3339
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet.Usage {
    public struct Users: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet.Usage {
    public var users: LangSmith.Path.V1.Fleet.Usage.Users { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Usage.Users {
    public func list(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        pageSize: Int64? = nil,
        cursor: String? = nil,
        sortBy: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortOrder? = nil,
        email: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UsageUserUsagePage {
        try await self.contract.v1.fleet.usage.users.list(
            LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery(startTime: startTime, endTime: endTime, pageSize: pageSize, cursor: cursor, sortBy: sortBy, sortOrder: sortOrder, email: email)
        )
    }
}
