public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct BulkExport: Sendable {
        package let contract: LangSmithContracts.API
        package let bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func bulkExport(_ bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.BulkExport { .init(contract: contract, bulkExportId: bulkExportId) }
}

extension LangSmith.Path.V1.BulkExport {
    public func get() async throws(LangSmith.Failure) -> LangSmith.BulkExport { try await self.contract.v1.bulkExports.get(bulkExportId: self.bulkExportId) }

    public func update() async throws(LangSmith.Failure) -> LangSmith.BulkExport {
        try await self.contract.v1.bulkExports.update(bulkExportId: self.bulkExportId, LangSmithContracts3.V1.BulkExports.Request.Update())
    }
}
