public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Platform.BulkExports {
    public struct Destinations: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Platform.BulkExports {
    public var destinations: LangSmith.Path.V2.Platform.BulkExports.Destinations { .init(contract: contract) }
}

extension LangSmith.Path.V2.Platform.BulkExports.Destinations {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportDestinationsResponse {
        try await self.contract.v2.platform.bulkExports.destinations.list(LangSmithContracts.API.V2.Platform.BulkExports.Destinations.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }
}
