public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.BulkExport {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.BulkExport {
    public var runs: LangSmith.Path.V1.BulkExport.Runs { .init(contract: contract, bulkExportId: bulkExportId) }
}

extension LangSmith.Path.V1.BulkExport.Runs {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> [LangSmith.BulkExportRun] {
        try await self.contract.v1.bulkExports.runs.list(bulkExportId: self.bulkExportId, LangSmithContracts3.V1.BulkExports.Runs.Request.ListBulkExportIdQuery(limit: limit, offset: offset))
    }
}
