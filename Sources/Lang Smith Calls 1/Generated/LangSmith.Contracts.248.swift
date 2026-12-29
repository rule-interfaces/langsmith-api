public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.BulkExports {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.BulkExports {
    public var runs: LangSmith.Path.V1.BulkExports.Runs { .init(contract: contract) }
}

extension LangSmith.Path.V1.BulkExports.Runs {
    public func list(sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> [LangSmith.BulkExportRun] {
        try await self.contract.v1.bulkExports.runs.list(LangSmithContracts3.V1.BulkExports.Runs.Request.ListQuery(sourceBulkExportId: sourceBulkExportId, limit: limit, offset: offset))
    }
}
