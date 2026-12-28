public import LangSmith_Calls_1
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V2.Platform {
    public struct BulkExports: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Platform {
    public var bulkExports: LangSmith.Path.V2.Platform.BulkExports { .init(contract: contract) }
}

extension LangSmith.Path.V2.Platform.BulkExports {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportsResponse {
        try await self.contract.v2.platform.bulkExports.list(LangSmithContracts.API.V2.Platform.BulkExports.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }
}
