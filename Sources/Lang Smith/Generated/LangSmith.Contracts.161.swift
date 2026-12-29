public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Platform.BulkExport {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Platform.BulkExport {
    public var runs: LangSmith.Path.V2.Platform.BulkExport.Runs { .init(contract: contract, bulkExportId: bulkExportId) }
}

extension LangSmith.Path.V2.Platform.BulkExport.Runs {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportRunsResponse {
        try await self.contract.v2.platform.bulkExports.runs.list(
            bulkExportId: self.bulkExportId,
            LangSmithContracts.API.V2.Platform.BulkExports.Runs.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
