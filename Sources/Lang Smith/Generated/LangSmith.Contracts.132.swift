public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.BulkExport {
    public struct Run: Sendable {
        package let contract: LangSmithContracts.API
        package let bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.BulkExport {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.BulkExport.Run { .init(contract: contract, bulkExportId: bulkExportId, runId: runId) }
}

extension LangSmith.Path.V1.BulkExport.Run {
    public func get() async throws(LangSmith.Failure) -> LangSmith.BulkExportRun { try await self.contract.v1.bulkExports.runs.get(bulkExportId: self.bulkExportId, runId: self.runId) }
}
