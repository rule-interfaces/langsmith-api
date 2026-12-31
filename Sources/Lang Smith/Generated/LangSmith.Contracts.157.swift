public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Platform {
    public struct BulkExport: Sendable {
        package let contract: LangSmithContracts.API
        package let bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Platform {
    public func bulkExport(_ bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Platform.BulkExport { .init(contract: contract, bulkExportId: bulkExportId) }
}
